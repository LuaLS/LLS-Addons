"""Check consumer calls, types, completions, definitions and diagnostics."""

import json
from pathlib import Path
import re


USAGE = json.loads(Path(__file__).with_name("usage.json").read_text("utf-8"))


def check_invalid(open_sample, name, invalid):
    _, issues = open_sample(name, [line for line, _ in invalid])
    expected = [(i, code) for i, (_, code) in enumerate(invalid, 1) if code]
    errors = sorted((item['range']['start']['line'] + 1, item['code']) for item in issues
                    if item.get('severity', 1) <= 2 and not item.get('tags'))
    if errors != expected:
        raise ValueError(f'{name} diagnostics: expected {expected}, got {errors}')


def check_values(query, issues, lines, expected, name):
    errors = [(item['range']['start']['line'] + 1, item['code']) for item in issues
              if item.get('severity', 1) <= 2 and not item.get('tags')]
    if errors:
        raise ValueError(f'{name} diagnostics: {errors}')
    for variable, value in expected.items():
        line = next(i for i, text in enumerate(lines) if text.lstrip().startswith(f'local {variable} ='))
        column = lines[line].index('local ') + len('local ')
        hover = query('hover', line, column).get('contents', {}).get('value', '')
        if f'local {variable}: {value}\n' not in hover:
            raise ValueError(f'{name}: expected {variable}: {value}, got {hover}')


def sample(open_sample, name, source, expected, fields=(), functions=()):
    lines = source.strip().splitlines()
    query, issues = open_sample(name, lines)
    errors = [(item['range']['start']['line'] + 1, item['code']) for item in issues
              if item.get('severity', 1) <= 2 and not item.get('tags')]
    if errors:
        raise ValueError(f'{name} diagnostics: {errors}')

    def labels(line, column):
        result = query('completion', line, column)
        items = result.get('items', []) if isinstance(result, dict) else result
        return {item['label'].split('(')[0].rstrip('?') for item in items}

    remaining = dict(expected)
    for i, text in enumerate(lines):
        locals_ = re.match(r'\s*local\s+([\w, ]+?)\s*=', text)
        if locals_:
            for match in re.finditer(r'\w+', locals_[1]):
                variable = match[0]
                if variable not in remaining:
                    continue
                column = locals_.start(1) + match.start()
                hover = query('hover', i, column).get('contents', {}).get('value', '')
                wanted = remaining.pop(variable)
                actual = re.search(r'local '+re.escape(variable)+r': ([^\n]+)', hover)
                if not actual or sorted(actual[1].split(' | ')) != sorted(wanted.split(' | ')):
                    raise ValueError(f'{name}:{i+1}: expected {variable}: {wanted}, got {hover}')
        for call in re.finditer(r'[.:](\w+)\(', text):
            key, column = call[1], call.start(1)
            if (key not in labels(i, column) or not query('definition', i, column)
                    or not query('signatureHelp', i, call.end()).get('signatures')):
                raise ValueError(f'{name}:{i+1}: missing completion, definition or signature for {key}')
    for fragment in functions:
        line = next(i for i, text in enumerate(lines) if fragment in text)
        start = lines[line].index(fragment)
        after = lines[line].index('(', start) + 1
        if (not query('definition', line, start)
                or not query('signatureHelp', line, after).get('signatures')):
            raise ValueError(f'{name}:{line+1}: missing definition or signature for {fragment}')
    if remaining:
        raise ValueError(f'{name}: missing sample variables {sorted(remaining)}')
    for fragment, keys in fields:
        line = next(i for i, text in enumerate(lines) if fragment in text)
        missing = set(keys) - labels(line, lines[line].index(fragment))
        if missing:
            raise ValueError(f'{name}:{line+1}: missing field completions {sorted(missing)}')


def check_usage(open_sample, check_invalid, name):
    case = USAGE[name]
    sample(open_sample, 'usage', '\n'.join(case['source']), case['types'],
           case.get('fields', ()), case.get('functions', ()))
    if not case['types'] or not any(code for _, code in case['invalid']):
        raise ValueError(f'{name}: expected both type and diagnostic assertions')
    check_invalid(open_sample, 'usage_invalid', case['invalid'])
