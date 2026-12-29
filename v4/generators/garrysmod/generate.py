"""Rebuild Garry's Mod hook declarations from the local signature list."""

import argparse
import hashlib
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
OUTPUT = HERE.parents[1] / 'packages/garrysmod/library/generated/hooks.lua'
DARKRP_OUTPUT = HERE.parents[1] / 'packages/darkrp/library/generated/hooks.lua'
ATOM = r'[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*(?:\[\])?\??'
KIND = re.compile(rf'{ATOM}(?:\|{ATOM})*', re.ASCII)
KEYWORDS = set('and break do else elseif end false for function goto if in local nil not or repeat return then true until while'.split())


def valid_name(name):
    return name not in KEYWORDS and re.fullmatch(r'[a-zA-Z_]\w*', name, re.ASCII)


def parse(rows):
    events = {}
    for row in rows:
        if not isinstance(row, str) or not row.strip():
            raise ValueError('Expected a signature string')
        head, _, tail = row.partition(' -> ')
        name, *params = head.split()
        if not valid_name(name) or name in events:
            raise ValueError(f'Invalid or duplicate event {name}')
        args = {}
        returns = tail.split()
        for param in params:
            key, kind = param.split(':')
            if not valid_name(key.removesuffix('?')) or key.removesuffix('?') in args:
                raise ValueError(f'Invalid or duplicate parameter in {row}')
            args[key.removesuffix('?')] = (key, kind)
        for kind in [*returns, *(arg[1] for arg in args.values())]:
            if not KIND.fullmatch(kind):
                raise ValueError(f'Invalid type in {row}')
        events[name] = (args, returns)
    return events


def render(events, digest, extension=False):
    lines = ['---@meta', '', f'-- Generated from local hook signatures (SHA-256 {digest}).',
             '', '---@class GM']
    if extension:
        lines.append('local GM = {}')
    else:
        lines.extend(['GM = {}', '', '---@type GM', 'GAMEMODE = GM'])
    overloads = {'Add': [], 'Run': [], 'Call': []}
    for name, (args, returns) in sorted(events.items()):
        lines.append('')
        lines.extend(f'---@param {key} {kind}' for key, kind in args.values())
        lines.extend(f'---@return {kind}' for kind in returns)
        lines.append(f'function GM:{name}({", ".join(args)}) end')
        typed = [f'{key}: {kind}' for key, kind in args.values()]
        result = ''
        if len(returns) == 1:
            result = ': ' + returns[0]
        elif returns:
            result = ': (' + ', '.join(returns) + ')'
        event = f"eventName: '{name}'"
        for identifier, callback in [('string', typed), ('Entity|Panel|table', ['self: any', *typed])]:
            signature = f'{event}, identifier: {identifier}, callback: fun({", ".join(callback)})'
            overloads['Add'].append(f'---@overload fun({signature})')
        for method, extra in [('Run', []), ('Call', ['gamemode: GM|table|nil'])]:
            parameters = ', '.join([event, *extra, *typed])
            overloads[method].append(f'---@overload fun({parameters}){result}')
    lines.extend(['', 'hook = {}', '', *overloads['Add'],
                  '---@param eventName string', '---@param identifier any', '---@param callback function',
                  'function hook.Add(eventName, identifier, callback) end'])
    if not extension:
        lines.extend(['', '---@param eventName string', '---@param identifier any',
                      'function hook.Remove(eventName, identifier) end', '',
                      '---@return table<string, table<any, function>>', 'function hook.GetTable() end'])
    for method in ('Run', 'Call'):
        lines.extend(['', *overloads[method], '---@param eventName string'])
        if method == 'Call':
            lines.append('---@param gamemode GM|table|nil')
        extra = 'gamemode, ' if method == 'Call' else ''
        lines.extend(['---@param ... any', '---@return any ...',
                      f'function hook.{method}(eventName, {extra}...) end'])
    return ('\r\n'.join(lines) + '\r\n').encode('utf-8')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--extra', type=Path)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--darkrp', action='store_true', help='Build DarkRP extensions only')
    options = parser.parse_args()
    rows = (HERE / 'hooks.txt').read_text(encoding='utf-8').splitlines()
    if options.output is None:
        options.output = DARKRP_OUTPUT if options.darkrp else OUTPUT
    base = set(parse(rows)) if options.darkrp else set()
    if options.darkrp:
        rows = (HERE / 'darkrp.txt').read_text(encoding='utf-8').splitlines()
    if options.extra:
        if options.output.resolve() in {OUTPUT.resolve(), DARKRP_OUTPUT.resolve()}:
            parser.error('Use --output to write custom declarations outside the packaged file')
        additional = json.loads(options.extra.read_text(encoding='utf-8'))
        if not isinstance(additional, list):
            parser.error('Expected a JSON array of additional hook signatures')
        rows.extend(additional)
    try:
        events = parse(rows)
    except ValueError as error:
        parser.error(str(error))
    digest = hashlib.sha256(('\n'.join(rows) + '\n').encode('utf-8')).hexdigest()
    duplicates = base.intersection(events)
    if duplicates:
        parser.error('DarkRP duplicates base hooks: ' + ', '.join(sorted(duplicates)))
    result = render(events, digest, extension=options.darkrp)
    if options.check:
        if not options.output.is_file() or options.output.read_bytes() != result:
            parser.error(f'Output differs from generated declarations: {options.output}')
    else:
        options.output.parent.mkdir(parents=True, exist_ok=True)
        options.output.write_bytes(result)
    print(f'{len(events)} hooks, signature SHA-256 {digest}')


if __name__ == '__main__':
    main()
