"""Generate StarfallEx declarations from the registered sandbox API."""

import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
from contracts import ALIASES, BUILTIN, CLASSES, CUSTOM, EXTRA, PARENTS, PARAMETERS, RETURNS

HERE = Path(__file__).resolve().parent
OUTPUT = HERE.parents[1] / 'packages/starfallex/library/generated'
REVISION = 'e0113c2c7ed3d557e196f43c292b1701c2f1d8e5'
SOURCE_SHA256 = '3a7f4b405f865a477086c844482e367a0681e70b3e2276db2879e42b3201e844'
DOC = re.compile(r'^[ \t]*---(?!-)[^\n]*(?:\n[ \t]*--[^\n]*)*', re.M)
TAG = re.compile(r'^\s*--+\s*@(\w+)[ \t]*([^\n]*)', re.M)
SYMBOL = re.compile(r'^(?:function\s+)?([\w.]+)[.:](\w+)\s*(?:=|\()', re.ASCII)
NAME = re.compile(r'[a-zA-Z_]\w*', re.ASCII)
KEYWORDS = set('and break do else elseif end false for function goto if in local nil not or repeat return then true until while'.split())


def enum_members(source):
    table = re.match(r'env\.(\w+)\s*=\s*\{([^}]*)\}', source)
    if not table:
        raise ValueError('Expected a static enum table')
    members = {}
    body = re.sub(r'--[^\n]*', '', table[2])
    field = re.compile(r'\s*(?:\[\s*("(?:\\.|[^"\\])*")\s*\]|(\w+))\s*=\s*([^,\n]+)\s*(?:,|$)')
    pos = 0
    while body[pos:].strip():
        item = field.match(body, pos)
        if not item:
            raise ValueError(f'Unexpected field in {table[1]} at offset {pos}')
        key = json.loads(item[1]) if item[1] else item[2]
        if key in members:
            raise ValueError(f'Duplicate key {table[1]}.{key}')
        members[key] = 'string' if item[3].startswith('"') else 'number'
        pos = item.end()
    return members


def load_sources(root):
    source = root / 'lua/starfall'
    paths = sorted(source.glob('libs*/*.lua'), key=lambda p: p.as_posix())
    digest = hashlib.sha256()
    blocks = []
    for path in paths:
        text = path.read_text(encoding='utf-8-sig')
        digest.update(path.relative_to(source).as_posix().encode() + b'\0' + text.encode() + b'\0')
        for block in DOC.finditer(text):
            tags = defaultdict(list)
            for key, value in TAG.findall(block[0]):
                tags[key].append(value.strip())
            tail = text[block.end():].lstrip()
            binding = tail.partition('\n')[0]
            if binding == 'env.UNIT = units':
                assigned = set(re.findall(r'^units\.(\w+)\s*=', text, re.M))
                if assigned != set(tags['field']):
                    raise ValueError('Changed UNIT assignments')
            elif first(tags, 'class') == 'table' and binding.startswith('env.'):
                binding = tail[:tail.index('}') + 1]
            blocks.append((tags, binding))
    if digest.hexdigest() != SOURCE_SHA256:
        raise ValueError(f'Expected StarfallEx {REVISION}, got input SHA-256 {digest.hexdigest()}')
    return blocks


def first(tags, key):
    return tags.get(key, [''])[0].partition(' ')[0]


def api_name(tags, binding):
    for text in (binding, first(tags, 'name') + '('):
        match = SYMBOL.match(text)
        if match:
            return match.groups()
    return None, None


def arguments(tags, key):
    args = []
    seen = set()
    for raw in tags['param']:
        kind, name, *_ = raw.split()
        if kind.startswith('...'):
            name, kind = '...', kind[3:] or 'any'
        optional = kind.endswith('?') or kind.endswith('|nil') or name.endswith('?')
        name = name.rstrip('?')
        kind = kind.rstrip('?').removesuffix('|nil')
        if name in KEYWORDS or name in seen:
            name = 'arg' + str(len(args) + 1)
        if name != '...' and not NAME.fullmatch(name):
            raise ValueError(f'Unknown argument in {key}: {name}')
        seen.add(name)
        args.append((name + ('?' if optional else ''), kind))
    if key in PARAMETERS:
        args = [tuple(arg.split(':', 1)) for arg in PARAMETERS[key].split()]
    return args


def results(tags, key):
    if key in RETURNS:
        return RETURNS[key]
    types = []
    for raw in tags['return']:
        kind = raw.split()[0]
        if kind.startswith('...'):
            kind = (kind[3:] or 'any') + ' ...'
        types.append(kind)
    return ', '.join(types)


def collect(blocks):
    owners = {'instance.env': 'builtins', 'socket_proxy': 'socket', 'lnavarea_methods': 'LockedNavArea',
              'lmaterial_methods': 'LockedMaterial', 'ss_methods_big': 'StringStream'}
    classes = {'LockedMaterial', 'LockedNavArea'}
    for tags, binding in blocks:
        category = first(tags, 'class')
        name = first(tags, 'name')
        if category == 'type':
            classes.add(name)
        if category in ('library', 'type'):
            owners.update({alias: name for alias in tags['libtbl']})
    groups = defaultdict(dict)
    hooks = {}
    constants = {}
    for tags, binding in blocks:
        category = first(tags, 'class')
        if category == 'hook':
            name = first(tags, 'name').lower()
            hooks[name] = arguments(tags, 'event.' + name)
        if category == 'table' and binding.startswith('env.'):
            name = binding.split()[0].split('.')[1]
            if name == 'UNIT':
                constants[name] = dict.fromkeys(tags['field'], 'number')
            else:
                constants[name] = enum_members(binding)
            missing = {row.split()[0] for row in tags['field']} - constants[name].keys()
            if missing:
                raise ValueError(f'Missing {name} fields: {sorted(missing)}')
        if category not in ('', 'function'):
            continue
        alias, field = api_name(tags, binding)
        if not alias or field.startswith('__'):
            continue
        owner = owners[alias]
        key = owner + '.' + field
        if key in BUILTIN:
            continue
        definition = arguments(tags, key), results(tags, key)
        if field in groups[owner] and groups[owner][field] != definition:
            raise ValueError(f'Conflicting signature for {key}')
        groups[owner][field] = definition
    for owner in classes:
        groups.setdefault(owner, {})
    for key, alias in ALIASES.items():
        owner, field = key.split('.')
        groups[owner][field] = groups[owner][alias]
    for key, definition in EXTRA.items():
        owner, field = key.split('.')
        params, _, result = definition.partition(' -> ')
        groups[owner][field] = [tuple(arg.split(':', 1)) for arg in params.split()], result
    missing = {key for key in (*CUSTOM, *PARAMETERS, *RETURNS) if not key.startswith('event.')}
    missing -= {owner + '.' + name for owner in groups for name in groups[owner]}
    if missing:
        raise ValueError('Unmatched overrides: ' + ', '.join(sorted(missing)))
    return groups, classes, hooks, constants


def render(owner, entries, classes, hooks):
    lines = ['---@meta', '']
    if owner == 'builtins':
        prefix = ''
    elif owner in classes:
        base = ': ' + PARENTS[owner] if owner in PARENTS else ''
        lines.append('---@class ' + owner + base)
        lines.extend(CLASSES.get(owner, []))
        lines.extend(['local Methods = {}', ''])
        prefix = 'Methods:'
    else:
        lines.extend([owner + ' = {}', ''])
        prefix = owner + '.'
    for field, (params, result) in sorted(entries.items()):
        key = owner + '.' + field
        if key == 'hook.add':
            for event, args in sorted(hooks.items()):
                values = ', '.join(name + ': ' + kind for name, kind in args)
                lines.append(f"---@overload fun(hookname: '{event}', name: string, func: fun({values}))")
        if key in CUSTOM:
            lines.extend(CUSTOM[key].splitlines())
        else:
            lines.extend(f'---@param {name} {kind}' for name, kind in params)
            if result:
                lines.append('---@return ' + result)
        actual = ', '.join(name.rstrip('?') for name, kind in params)
        lines.extend([f'function {prefix}{field}({actual}) end', ''])
    return lines


def enum_lines(constants):
    lines = ['---@meta', '']
    for name, keys in sorted(constants.items()):
        lines.append(name + ' = {')
        for key, kind in sorted(keys.items()):
            index = key if NAME.fullmatch(key) and key not in KEYWORDS else '[' + json.dumps(key) + ']'
            value = "''" if kind == 'string' else '0'
            lines.extend(['    ---@type ' + kind, f'    {index} = {value},'])
        lines.extend(['}', ''])
    return lines


def generate(root):
    groups, classes, hooks, constants = collect(load_sources(root))
    files = {'constants.lua': enum_lines(constants)}
    for owner, entries in sorted(groups.items()):
        folder = 'objects/' if owner in classes else 'modules/'
        files[folder + owner + '.lua'] = render(owner, entries, classes, hooks)
    print(f'{len(classes)} types, {len(hooks)} hooks, {sum(map(len, groups.values()))} functions')
    return {key: ('\r\n'.join(text).rstrip() + '\r\n').encode() for key, text in files.items()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path)
    parser.add_argument('--check', action='store_true')
    options = parser.parse_args()
    try:
        files = generate(options.source)
    except ValueError as error:
        parser.error(str(error))
    expected = {OUTPUT / name for name in files}
    stale = set(OUTPUT.rglob('*.lua')) - expected
    if stale:
        parser.error('Unexpected generated files: ' + ', '.join(map(str, sorted(stale))))
    for name, content in files.items():
        path = OUTPUT / name
        if options.check:
            if not path.is_file() or path.read_bytes() != content:
                parser.error(f'Outdated output: {name}')
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)


if __name__ == '__main__':
    main()
