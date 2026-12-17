#!/usr/bin/env python
"""Derive the change tables of the Committee Note from the SARIF 2.1.0 Errata 01 and SARIF 2.2 schemas and prose.

Without options, check that the tables in prose/edit/src/ are current and that every removed element
has an entry in replacements.json (exit 1 if not); with --write, write the tables.
With --refresh-sections HTML, compare the prose of both versions section by section first:
HTML is the published SARIF 2.1.0 Errata 01 complete HTML, the SARIF 2.2 prose comes from its git tag.
"""

from __future__ import annotations

import argparse
import difflib
import hashlib
import html
import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
NOTE = HERE.parent
SCHEMAS = NOTE / 'referenced_schema'
SRC = NOTE / 'prose' / 'edit' / 'src'
REPLACEMENTS = HERE / 'replacements.json'
SECTIONS = HERE / 'section-comparison.json'

OLD, NEW = 'sarif-v2.1.0-errata01', 'sarif-v2.2-csd01'
SCHEMA_FILES = {
    'sarif': ('sarif-schema-2.1.0.json', 'sarif.json', 'SARIF Schema'),
    'external': (
        'sarif-external-property-file-schema-2.1.0.json',
        'sarif-external-property-file.json',
        'External Property File Schema',
    ),
}
SCHEMA_URL = re.compile(
    r'^https://docs\.oasis-open\.org/sarif/sarif/v2\.[12](?:\.0)?/(?:errata01/os/)?(?:schemas?/)?'
    r'(sarif|sarif-external-property-file)(?:-schema)?(?:-2\.1\.0)?\.json$'
)
NEW_PROSE = ('sarif-2.2-csd-01-20261009', 'sarif-2.2/prose/share/sarif-v2.2-draft.md')
SCALAR_FACTS = (
    'type', 'const', 'format', 'pattern', 'minLength', 'maxLength', 'minItems', 'maxItems',
    'minimum', 'maximum', 'uniqueItems', 'minProperties', 'default', 'additionalProperties',
)  # fmt: skip
EDITORIAL_SHARE = 0.05  # a section with at most this share of changed words counts as editorially changed
TYPOGRAPHY = str.maketrans({'\u201c': '"', '\u201d': '"', '\u2018': "'", '\u2019': "'", '\u00a0': ' ', '\u2011': '-'})
SOURCE_HEADINGS = re.compile(r'<h([1-4])[^>]*>(.*?)</h\1>|<p class=(AppendixHeading[12])[^>]*>(.*?)</p>', re.S)


def segment(name: str) -> str:
    """Return the JSONPath step for a property name."""
    return f'.{name}' if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', name) else f"['{name}']"


def pointer_to_path(pointer: str) -> str:
    """Translate a JSON pointer into a schema into the element path it names."""
    path, steps = '$', iter(s.replace('~1', '/').replace('~0', '~') for s in pointer.strip('/').split('/') if s)
    for step in steps:
        if step == 'properties':
            path += segment(next(steps))
        elif step in ('$defs', 'definitions'):
            path += "['$defs']" + segment(next(steps))
        elif step == 'items':
            path += '[*]'
        else:
            path += f'/{step}'
    return path


def reference(ref: str) -> str:
    """Name a $ref target independently of the SARIF version and schema dialect that hold it."""
    target, _, pointer = ref.partition('#')
    if not target:
        return pointer_to_path(pointer)
    known = SCHEMA_URL.match(target) or re.match(
        r'^(sarif|sarif-external-property-file)(?:-schema)?(?:-2\.1\.0)?\.json$', target
    )
    if not known:
        return ref
    return f'{known[1]}: {pointer_to_path(pointer)}' if pointer else f'{known[1]} schema'


def facts(node: dict[str, Any], required: bool) -> dict[str, Any]:
    """Collect the comparable facts of one schema node."""
    found: dict[str, Any] = {k: node[k] for k in SCALAR_FACTS if k in node}
    if isinstance(found.get('additionalProperties'), dict):
        found['additionalProperties'] = True
    if 'enum' in node:
        found['enum'] = sorted(map(str, node['enum']))
    if '$ref' in node:
        found['$ref'] = reference(node['$ref'])
    for combinator in ('oneOf', 'anyOf', 'allOf'):
        if combinator in node:
            found[combinator] = [
                reference(alt['$ref']) if '$ref' in alt else json.dumps(alt, sort_keys=True) for alt in node[combinator]
            ]
    found['required'] = required
    return found


def first_sentence(text: str) -> str:
    """Return the first sentence of a description, whole and ending in a full stop."""
    sentence = text.split('. ')[0].strip()
    return sentence if not sentence or sentence.endswith('.') else sentence + '.'


def walk(
    node: dict[str, Any], path: str, required: bool, out: dict[str, dict[str, Any]], titles: dict[str, str]
) -> None:
    """Record the facts of a node and its descendants by element path."""
    out[path] = facts(node, required)
    titles[path] = node.get('title', '') or first_sentence(node.get('description', ''))
    needed = set(node.get('required', []))
    for name, child in node.get('properties', {}).items():
        walk(child, path + segment(name), name in needed, out, titles)
    if isinstance(node.get('items'), dict):
        walk(node['items'], path + '[*]', False, out, titles)
    if isinstance(node.get('additionalProperties'), dict):
        walk(node['additionalProperties'], path + '.*', False, out, titles)


def elements(schema: dict[str, Any]) -> tuple[dict[str, dict[str, Any]], dict[str, str]]:
    """Return the facts and titles of every element of a schema, definitions first."""
    out: dict[str, dict[str, Any]] = {}
    titles: dict[str, str] = {}
    for name, definition in {**schema.get('definitions', {}), **schema.get('$defs', {})}.items():
        walk(definition, f"$['$defs']{segment(name)}", False, out, titles)
    needed = set(schema.get('required', []))
    for name, child in schema.get('properties', {}).items():
        walk(child, '$' + segment(name), name in needed, out, titles)
    return out, titles


def show(value: Any) -> str:
    """Render a fact value as inline code."""
    if isinstance(value, list):
        return ', '.join(f'`{v}`' for v in value)
    return f'`{json.dumps(value) if not isinstance(value, str) else value}`'


def describe(old: dict[str, Any], new: dict[str, Any]) -> list[str]:
    """Describe in words how the facts of one element changed."""
    changes = []
    for key in sorted(set(old) | set(new)):
        before, after = old.get(key), new.get(key)
        if before == after:
            continue
        if key == 'additionalProperties' and after is False:
            changes.append('closed: no additional properties')
        elif key == 'uniqueItems' and after is True:
            changes.append('items unique')
        elif key == 'required':
            changes.append('now required' if after else 'no longer required')
        elif key == 'enum' and before and after:
            added, removed = [v for v in after if v not in before], [v for v in before if v not in after]
            parts = [
                'values added: ' + show(added) if added else '',
                'values removed: ' + show(removed) if removed else '',
            ]
            changes.append('; '.join(p for p in parts if p))
        elif key in ('pattern', 'oneOf', 'anyOf', 'allOf') and before is not None and after is not None:
            changes.append(f'{key} changed')
        elif before is None:
            changes.append('pattern added' if key == 'pattern' else f'{key} added: {show(after)}')
        elif after is None:
            changes.append('pattern removed' if key == 'pattern' else f'{key} removed (was {show(before)})')
        else:
            changes.append(f'{key}: {show(before)} -> {show(after)}')
    return changes


def change(old: dict[str, Any], new: dict[str, Any], schema: dict[str, dict[str, Any]]) -> list[str]:
    """Describe a change, treating a move of inline constraints into a shared definition as such."""
    target = new.get('$ref', '')
    if '$ref' in old or target not in schema:
        return describe(old, new)
    inline = {k: v for k, v in old.items() if k != 'required'}
    shared = {k: v for k, v in schema[target].items() if k != 'required'}
    moved = f'constraints moved into the shared definition `{target}`'
    return [moved] + describe(inline, shared) + describe({'required': old['required']}, {'required': new['required']})


def cell(text: str) -> str:
    """Escape a table cell."""
    return text.replace('|', '\\|')


def table(caption: str, label: str, header: list[str], rows: list[list[str]]) -> list[str]:
    """Render a GFM table with its nide caption, or a sentence when there are no rows."""
    if not rows:
        return ['None.', '']
    lines = ['| ' + ' | '.join(header) + ' |', '|' + '|'.join(':---' for _ in header) + '|']
    lines += ['| ' + ' | '.join(cell(c) for c in row) + ' |' for row in rows]
    return lines + ['', f'Table: {caption}.{{#tab:{label}}}', '']


def schema_section(kind: str, number: str, replacements: dict[str, dict[str, str]], problems: list[str]) -> list[str]:
    """Render the new, changed and removed elements of one schema."""
    old_file, new_file, heading = SCHEMA_FILES[kind]
    old_schema = json.loads((SCHEMAS / OLD / old_file).read_text(encoding='utf-8'))
    new_schema = json.loads((SCHEMAS / NEW / new_file).read_text(encoding='utf-8'))
    old, _ = elements(old_schema)
    new, titles = elements(new_schema)
    added = [p for p in new if p not in old]
    removed = [p for p in old if p not in new]
    changed = [(p, change(old[p], new[p], new)) for p in new if p in old and old[p] != new[p]]
    for path in removed:
        if path not in replacements:
            problems.append(f'{kind}: removed element {path} has no entry in {REPLACEMENTS.name}')
    for path, entry in replacements.items():
        if path not in removed:
            problems.append(f'{kind}: {REPLACEMENTS.name} names {path}, which is not a removed element')
        elif entry.get('by') and entry['by'] not in new:
            problems.append(f'{kind}: replacement {entry["by"]} of {path} is not an element of SARIF 2.2')
    dialect = f'`{old_schema.get("$schema")}` -> `{new_schema.get("$schema")}`'
    out = [f'## {number} {heading}{{#{kind}-schema-changes}}', '']
    if old_schema.get('$schema') != new_schema.get('$schema'):
        out += [f'The schema dialect changes: {dialect}.', '']
    out += [f'### {number}.1 New Elements{{#new-{kind}-elements}}', '']
    rows = [[f'`{p}`', titles[p] or (f'see `{new[p]["$ref"]}`' if '$ref' in new[p] else '')] for p in added]
    out += table(f'Elements new in the {heading} of SARIF 2.2', f'new-{kind}', ['Element', 'Title or Reference'], rows)
    out += [f'### {number}.2 Changed Elements{{#changed-{kind}-elements}}', '']
    rows = [[f'`{p}`', '; '.join(c)] for p, c in changed]
    out += table(
        f'Elements changed in the {heading} from SARIF 2.1.0 to SARIF 2.2',
        f'changed-{kind}',
        ['Element', 'Change'],
        rows,
    )
    out += [f'### {number}.3 Removed Elements{{#removed-{kind}-elements}}', '']
    rows = [
        [
            f'`{p}`',
            f'`{replacements[p]["by"]}`' if replacements.get(p, {}).get('by') else '-',
            replacements.get(p, {}).get('note', ''),
        ]
        for p in removed
    ]
    caption = f'Elements of the {heading} of SARIF 2.1.0 removed in SARIF 2.2'
    out += table(caption, f'removed-{kind}', ['SARIF 2.1.0 Element', 'SARIF 2.2 Successor', 'Note'], rows)
    return out


def words(text: str, markup: str) -> list[str]:
    """Normalize section text to comparable words: no markup, numbering, citation brackets or typographic quotes."""
    if markup == 'html':
        text = html.unescape(re.sub(r'<[^>]+>', ' ', text))
    else:
        text = re.sub(r'</?(?:a|mark|br|sup|sub|span|div)\b[^>]*>', ' ', text)
        text = re.sub(r'^```\S*', ' ', text, flags=re.M)
        text = re.sub(
            r'\[(?:(?:Annex|Appendix)\s+)?(?:[A-Z]\.)?[0-9A-Z]+(?:\.\d+)*\.?\s+"[^"\]]*"\]\([^)]*\)', ' 9.9 ', text
        )  # titled citations
        text = html.unescape(re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', text))
    text = text.translate(TYPOGRAPHY)
    text = re.sub(
        r'(?:\u00a7\s*)?\b(?:[A-Z]\.)?\d+(?:\.\d+)+\b|\bAppendix\s+[A-Z0-9]+\b|\bAnnex\s+[A-Z]\b', ' SECTION ', text
    )
    text = re.sub(r'\b(example|note)\s+\d+\s*:', r'\1:', text, flags=re.I)
    text = re.sub(r'[`*_\\|#>{}\[\]]', ' ', text)
    found = re.findall(r"[A-Za-z0-9$\"'.,:;()/=+-]+", text.lower())
    return [w for w in found if w not in ('o', '-', ':', '\u00b7') and not re.fullmatch(r':?-+:?', w)]


def norm_title(title: str) -> str:
    """Reduce a section title to lower-case words."""
    title = re.sub(r'\((?:informative|normative|non-normative)\)', ' ', title.lower())
    return re.sub(r'[^a-z0-9$]+', ' ', title).strip()


def split_number(heading: str) -> tuple[str, str]:
    """Split a heading into its number (or appendix label) and its title."""
    found = re.match(r'^((?:Appendix|Annex)\s+[A-Z0-9]+\.?|[A-Z]?\.?\d+(?:\.\d+)*\.?)\s+(.*)$', heading.strip())
    return (found[1].rstrip('.'), found[2].strip()) if found else ('', heading.strip())


def old_sections(source: str) -> list[dict[str, Any]]:
    """Cut the SARIF 2.1.0 Errata 01 complete HTML into sections."""
    marks = list(SOURCE_HEADINGS.finditer(source))
    out = []
    for i, mark in enumerate(marks):
        level = int(mark[1]) if mark[1] else int(mark[3][-1])
        heading = re.sub(r'\s+', ' ', html.unescape(re.sub(r'<[^>]+>', '', mark[2] or mark[4]))).strip()
        body = source[mark.end() : marks[i + 1].start() if i + 1 < len(marks) else len(source)]
        number, title = split_number(heading)
        out.append({'level': level, 'number': number, 'title': title, 'words': words(body, 'html')})
    return out


def new_sections(source: str) -> list[dict[str, Any]]:
    """Cut the SARIF 2.2 prose (GFM) into sections, from the first numbered chapter on."""
    out: list[dict[str, Any]] = []
    body: list[str] = []
    for line in source.splitlines() + ['# END']:
        heading = re.match(r'^(#{1,6}) (.*?)(?:<a id=.*)?$', line)
        if not heading:
            body.append(line)
            continue
        if out:
            out[-1]['words'] = words('\n'.join(body), 'md')
        body = []
        number, title = split_number(heading[2])
        if number == '1' or out:
            out.append({'level': len(heading[1]), 'number': number, 'title': title, 'words': []})
    return [s for s in out if s['title'] != 'END']


def with_paths(sections: list[dict[str, Any]]) -> list[dict[str, Any]]:
    """Add to each section the path of normalized titles from its chapter down, and a number where it has none."""
    stack: list[str] = []
    numbers: list[str] = []
    children: list[int] = []
    for section in sections:
        level = section['level']
        del stack[level - 1 :], numbers[level - 1 :], children[level:]
        children += [0] * (level - len(children))
        children[level - 1] += 1
        if not section['number'] and numbers:
            section['number'] = f'{numbers[-1]}.{children[level - 1]}'
        stack.append(norm_title(section['title']))
        numbers.append(section['number'])
        section['path'] = ' / '.join(stack)
    return sections


def compare_sections(old: list[dict[str, Any]], new: list[dict[str, Any]]) -> list[dict[str, Any]]:
    """Match sections by title path, then by text, and weigh the words changed in each pair."""
    by_path = {s['path']: s for s in old}
    matched: dict[int, dict[str, Any]] = {}
    for i, section in enumerate(new):
        if section['path'] in by_path:
            matched[i] = by_path.pop(section['path'])
    left = list(by_path.values())
    for i, section in enumerate(new):
        if i in matched or len(section['words']) < 20:
            continue
        best = max(left, key=lambda s: ratio(s['words'], section['words']), default=None)
        if best is not None and ratio(best['words'], section['words']) >= 0.6:
            matched[i] = best
            left.remove(best)
    rows = []
    for i, section in enumerate(new):
        before = matched.get(i)
        changed, total = weigh(before['words'] if before else [], section['words'])
        rows.append({
            'old': before['number'] if before else '', 'old_title': before['title'] if before else '',
            'new': section['number'], 'title': section['title'], 'words': total, 'changed': changed,
        })  # fmt: skip
    rows += [
        {
            'old': s['number'],
            'old_title': s['title'],
            'new': '',
            'title': '',
            'words': len(s['words']),
            'changed': len(s['words']),
        }
        for s in left
    ]
    return rows


def ratio(a: list[str], b: list[str]) -> float:
    """Return the similarity of two word lists."""
    return difflib.SequenceMatcher(None, a, b, autojunk=False).ratio()


def weigh(a: list[str], b: list[str]) -> tuple[int, int]:
    """Return the words changed between two word lists and the size of the larger one."""
    opcodes = difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes()
    changed = sum(max(i2 - i1, j2 - j1) for tag, i1, i2, j1, j2 in opcodes if tag != 'equal')
    return changed, max(len(a), len(b))


def refresh_sections(html_path: Path) -> None:
    """Compare the prose of both versions and store the result."""
    raw = html_path.read_bytes()
    old = with_paths(old_sections(raw.decode('cp1252')))
    repository = NOTE.parents[2]
    tag, source = NEW_PROSE
    text = subprocess.run(
        ['git', '-C', str(repository), 'show', f'{tag}:{source}'], check=True, capture_output=True, text=True
    ).stdout
    new = with_paths(new_sections(text))
    rows = compare_sections(old, new)
    record = {
        'old': {'source': html_path.name, 'sha256': hashlib.sha256(raw).hexdigest(), 'sections': len(old)},
        'new': {'source': f'{tag}:{source}', 'sections': len(new)},
        'rows': rows,
    }
    SECTIONS.write_text(json.dumps(record, indent=1) + '\n', encoding='utf-8')
    print(f'compared {len(old)} sections of SARIF 2.1.0 Errata 01 with {len(new)} of SARIF 2.2')


def section_tables() -> list[str]:
    """Render the weighted comparison of the prose."""
    rows = json.loads(SECTIONS.read_text(encoding='utf-8'))['rows']
    new = [r for r in rows if r['new'] and not r['old']]
    gone = [r for r in rows if r['old'] and not r['new']]
    changed = [
        r for r in rows if r['old'] and r['new'] and r['changed'] and r['changed'] > EDITORIAL_SHARE * r['words']
    ]

    def share(row: dict[str, Any]) -> str:
        return f'{round(100 * row["changed"] / row["words"])} %' if row['words'] else '-'

    out = ['## D.3 Prose{#prose-changes}', '']
    out += ['### D.3.1 New Sections{#new-sections}', '']
    out += table('Sections of SARIF 2.2 without a counterpart in SARIF 2.1.0', 'new-sections', ['SARIF 2.2', 'Title', 'Words'],
                 [[r['new'], r['title'], str(r['words'])] for r in new])  # fmt: skip
    out += ['### D.3.2 Changed Sections{#changed-sections}', '']
    out += [
        f'Sections whose text changed in more than {round(100 * EDITORIAL_SHARE)} % of their words, after renumbering and markup are set aside.',
        '',
    ]
    out += table('Sections changed from SARIF 2.1.0 to SARIF 2.2, by the share of words changed', 'changed-sections',
                 ['SARIF 2.1.0', 'SARIF 2.2', 'Title', 'Words Changed', 'Share'],
                 [[r['old'], r['new'], r['title'], str(r['changed']), share(r)] for r in changed])  # fmt: skip
    out += ['### D.3.3 Removed Sections{#removed-sections}', '']
    out += table('Sections of SARIF 2.1.0 without a counterpart in SARIF 2.2', 'removed-sections', ['SARIF 2.1.0', 'Title', 'Words'],
                 [[r['old'], r['old_title'], str(r['words'])] for r in gone])  # fmt: skip
    out += ['### D.3.4 Renumbered Sections{#renumbered-sections}', '']
    moved = [r for r in rows if r['old'] and r['new'] and r['old'].count('.') <= 1 and r['old'] != r['new']]
    out += table('Chapters and objects of SARIF 2.1.0 and their numbers in SARIF 2.2', 'renumbered-sections',
                 ['SARIF 2.1.0', 'SARIF 2.2', 'Title'], [[r['old'], r['new'], r['title']] for r in moved])  # fmt: skip
    return out


def derive() -> tuple[dict[Path, str], list[str]]:
    """Return the derived source files by path and the problems found."""
    replacements = json.loads(REPLACEMENTS.read_text(encoding='utf-8'))
    problems: list[str] = []
    lines = [
        '# Appendix D. Change Tables',
        '',
        'The tables in this appendix compare the JSON schemas and the prose of',
        'SARIF 2.1.0 Errata 01 [cite](#SARIF-v2.1.0) and SARIF 2.2 [cite](#SARIF-v2.2) element by element and section by section.',
        "A schema element is named by its path; a definition by `$['$defs']` followed by its name,",
        'also where SARIF 2.1.0 calls the definitions `definitions`.',
        'An element defined through a reference to a definition is not repeated below it: the changes of the definition apply.',
        'Titles and descriptions of elements are not compared.',
        'The schema tables list what the schemas allow: values that only the prose defines, such as the new well-known kinds of',
        '`threadFlowLocation.kinds`, the new sample `sourceLanguage` values, and `bytes` for `run.columnKind`, are listed in [sec](#new-values).',
        '',
    ]
    for number, kind in (('D.1', 'sarif'), ('D.2', 'external')):
        lines += schema_section(kind, number, replacements.get(kind, {}), problems)
    lines += section_tables()
    return {SRC / 'change-tables.md': '\n'.join(lines).rstrip('\n') + '\n'}, problems


def main(argv: list[str]) -> int:
    """Check or write the derived tables."""
    parser = argparse.ArgumentParser(description=(__doc__ or '').splitlines()[0])
    parser.add_argument('--write', action='store_true', help='write the derived tables instead of checking them')
    parser.add_argument(
        '--refresh-sections',
        metavar='HTML',
        type=Path,
        help='compare the prose again, from this SARIF 2.1.0 Errata 01 HTML',
    )
    options = parser.parse_args(argv)
    if options.refresh_sections:
        refresh_sections(options.refresh_sections)
    derived, problems = derive()
    for path, text in derived.items():
        current = path.read_text(encoding='utf-8') if path.exists() else None
        if current == text:
            continue
        if options.write:
            path.write_text(text, encoding='utf-8')
            print(f'wrote {path.relative_to(NOTE)}')
        else:
            problems.append(f'{path.relative_to(NOTE)} is stale: run {Path(__file__).name} --write')
    for problem in problems:
        print(f'FAIL {problem}')
    if not problems:
        print('OK change tables are current and every removed element has a successor entry')
    return 1 if problems else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
