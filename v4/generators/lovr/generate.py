"""Build LÖVR 0.19 declarations from local runtime and API source trees."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
import facts
from contracts import ALIASES, EXTRA, INDIRECT, OPTIONAL, PARAMETER, adapt, returns, translate

OUTPUT = Path(__file__).resolve().parents[2] / 'packages/lovr/library/generated'
RUNTIME_SHA256 = 'fef30f0f0f50929d2f982e298cc7e8112781206bd11de137b811c939de7cffa6'
API_SHA256 = '5d7fd2e65630997c039292688b4df93e69e555d79b30832573acbbdf103f3bc7'


def alias_lines(documents, enums):
    lines = ['---@meta', '', *ALIASES, '']
    choices = {key.split('/')[-1]: [item['name'] for item in doc['values']]
               for key, doc in documents.items() if 'values' in doc}
    for name, values in enums.items():
        if name == 'KeyboardKey':
            name = 'KeyCode'
        if name == 'Device':
            values = [*values, 'left', 'right']
        choices[name] = values
    for name, values in sorted(choices.items()):
        lines.append('---@alias ' + name)
        for item in dict.fromkeys(values):
            lines.append('---| ' + json.dumps(item.replace('\\\\', '\\'), ensure_ascii=False))
        lines.append('')
    return lines


def title(name):
    return name[:1].upper() + name[1:]


def record(lines, name, entry, inputs):
    fields = entry['table']
    array = fields[0]['name'].startswith('[]')
    lines.extend(['---@class ' + name])
    inner = []
    for field in fields:
        raw = field['name']
        key = raw.removeprefix('[]').removeprefix('.')
        kind = translate(field['type'])
        if field.get('table'):
            kind = record(inner, name + '.' + title(key), field, inputs)
        if name.endswith('.NewSampler.Parameters'):
            if key == 'filter':
                kind += '|FilterMode'
            if key == 'wrap':
                kind += '|WrapMode'
        if name == 'Lovr.Callbacks.Conf.T' and key == 'window':
            lines.extend([f'---@field (get) window {kind}', f'---@field (set) window {kind}|nil|false'])
            continue
        if name == 'Lovr.Callbacks.Conf.T.Headset' and key in ('supersample', 'overlay'):
            kind = 'boolean|number'
        if name == 'Lovr.Physics.World.SetCallbacks.Callbacks' and key in ('filter', 'enter', 'exit', 'contact'):
            kind = 'fun(a:Collider,b:Collider' + ('):boolean' if key == 'filter' else ',contact:Contact)')
        optional = inputs
        if name.startswith('Lovr.Callbacks.Conf.T'):
            optional = key in ('samplerate', 'icon')
        marker = '?' if optional else ''
        lines.append(f'---@field {key}{marker} {kind}')
    if name == 'Lovr.Callbacks.Conf.T.Modules':
        lines.append('---@field task boolean')
    if name == 'Lovr.Callbacks.Conf.T.Headset':
        lines.extend(['---@field debug boolean', '---@field controllerskeleton ControllerSkeletonMode',
                      '---@field extensions? string[]'])
    lines.extend(['', *inner])
    return name + ('[]' if array else '')


def signatures(path, doc, body, records):
    owner, name = facts.location(path)
    key = owner + '.' + name
    types = {}
    for side in ('arguments', 'returns'):
        for field, spec in doc[side].items():
            kind = translate(spec['type'])
            if spec.get('table'):
                label = 'Lovr.' + '.'.join(map(title, [*path.split('/'), field]))
                shape = record(records, label, spec, side == 'arguments')
                kind = kind.replace('table', shape)
            types[side, field] = kind
    result = []
    for version in doc['variants']:
        names = version.get('arguments', [])
        params = []
        for field in names:
            label = key + '.' + field
            kind = PARAMETER.get(label, types['arguments', field])
            if field.startswith('...'):
                params.append(('...', kind))
                continue
            optional = 'default' in doc['arguments'][field] or label in OPTIONAL
            if kind.endswith('?'):
                optional = True
                kind = kind[:-1]
            if field == 'callback' and label in PARAMETER:
                optional = False
            if optional and any(x == 'callback' for x in names[names.index(field) + 1:]):
                kind += '|nil'
                optional = False
            params.append((field + ('?' if optional else ''), kind))
        values = [('... ' if var.startswith('...') else '') + types['returns', var]
                  for var in version.get('returns', [])]
        entry = params, returns(key, body, values, names)
        if entry not in result:
            result.append(entry)
    return adapt(key, result)


def overload(params, result):
    args = ', '.join(p + ': ' + t for p, t in params)
    if result and (',' in result or result.startswith('...')):
        result = '(' + result + ')'
    return 'fun(' + args + ')' + (': ' + result if result else '')


def base(owner, parents):
    lines = ['---@meta', '']
    if owner in ('vector', 'quaternion'):
        lines.append('---@class ' + owner)
        coords = 'xyz' if owner == 'vector' else 'xyzw'
        lines.extend('---@field ' + k + ' number' for k in coords)
        if owner == 'vector':
            lines += ['---@overload fun(x?:number,y?:number,z?:number):vector',
                      '---@overload fun(v:vector):vector', '---@operator unm: vector']
            for op in ('add', 'sub', 'mul', 'div'):
                for other in ('number', 'vector'):
                    lines.append(f'---@operator {op}({other}): vector')
        else:
            lines += ['---@overload fun():quaternion', '---@overload fun(q:quaternion):quaternion',
                      '---@overload fun(angle:number,ax:number,ay:number,az:number):quaternion',
                      '---@operator mul(vector): vector', '---@operator mul(quaternion): quaternion']
        lines.extend([owner + ' = {}', ''])
        return lines, owner + '.'
    if owner in parents:
        suffix = ': ' + parents[owner] if parents[owner] else ''
        lines.append('---@class ' + owner + suffix)
        if owner == 'Mat4':
            lines += ['---@operator mul(Mat4): Mat4', '---@operator mul(vector): vector']
        lines.extend(['local Methods = {}', ''])
        return lines, 'Methods:'
    if owner == '':
        lines.extend(['---@class lovr', 'lovr = {}', ''])
        return lines, 'lovr.'
    lines.extend(['lovr.' + owner + ' = {}', ''])
    return lines, 'lovr.' + owner + '.'


def render(owner, entries, parents):
    if owner == 'callbacks':
        lines = ['---@meta', '', '---@class lovr']
        for name, (versions, deprecated) in sorted(entries.items()):
            if deprecated or len(versions) != 1:
                raise ValueError(f'Review callback {name} before generating its field')
            lines.append(f'---@field {name} ' + overload(*versions[0]))
        return lines
    lines, prefix = base(owner, parents)
    for name, (versions, deprecated) in sorted(entries.items()):
        args, result = versions[0]
        if deprecated:
            lines.append('---@deprecated')
        for params, ret in versions[1:]:
            lines.append('---@overload ' + overload(params, ret))
        lines.extend('---@param ' + k + ' ' + t for k, t in args)
        if result:
            lines.append('---@return ' + result)
        names = ', '.join(k.rstrip('?') for k, _ in args)
        lines.extend([f'function {prefix}{name}({names}) end', ''])
    return lines


def generate(runtime, api):
    exports, enums, blocks, rt_digest = facts.entry_points(runtime)
    docs, doc_digest = facts.inventory(api / 'api/lovr')
    if rt_digest != RUNTIME_SHA256 or doc_digest != API_SHA256:
        raise ValueError(f'Unexpected source revisions: bindings {rt_digest}, API {doc_digest}')
    parents = {path.split('/')[-2]: doc['extends'] for path, doc in docs.items() if 'extends' in doc}
    parents['Object'] = None
    records = ['---@meta', '']
    groups = defaultdict(dict)
    for path, doc in sorted(docs.items()):
        if 'variants' not in doc:
            continue
        owner, name = facts.location(path)
        key = owner + '.' + name
        if (owner, name) not in exports and key not in INDIRECT and owner != 'callbacks':
            raise ValueError('Unknown binding: ' + path)
        body = blocks.get(exports.get((owner, name)), '')
        versions = signatures(path, doc, body, records)
        groups[owner][name] = versions, bool(doc.get('deprecated'))
    for key, (signature, result) in EXTRA.items():
        owner, name = key.split('.')
        if (owner, name) not in exports or name in groups[owner]:
            raise ValueError('Unexpected extra binding: ' + key)
        args = [tuple(s.split(':', 1)) for s in signature.split()]
        groups[owner][name] = [(args, result)], False
    missing = set(exports) - {(o, n) for o in groups for n in groups[o]}
    if missing:
        raise ValueError(f'Uncovered bindings: {sorted(missing)}')
    for owner in parents:
        groups.setdefault(owner, {})
    files = {'enums.lua': alias_lines(docs, enums), 'records.lua': records}
    for owner, entries in groups.items():
        folder = 'objects/' if owner in parents else 'modules/'
        files[folder + (owner or 'lovr') + '.lua'] = render(owner, entries, parents)
    print(f'{len(exports)} direct exports, {len(parents)} object types, {sum(map(len, groups.values()))} signatures')
    return {k: ('\r\n'.join(v).rstrip() + '\r\n').encode() for k, v in files.items()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('runtime', type=Path)
    parser.add_argument('api', type=Path)
    parser.add_argument('--check', action='store_true')
    options = parser.parse_args()
    try:
        files = generate(options.runtime, options.api)
    except ValueError as error:
        parser.error(str(error))
    stale = set(OUTPUT.rglob('*.lua')) - {OUTPUT / name for name in files}
    if stale:
        parser.error('Unexpected files: ' + ', '.join(map(str, sorted(stale))))
    for name, data in files.items():
        path = OUTPUT / name
        if options.check:
            if not path.is_file() or path.read_bytes() != data:
                parser.error('Output differs: ' + name)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)


if __name__ == '__main__':
    main()
