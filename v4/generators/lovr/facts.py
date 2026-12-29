"""Read literal signature tables as data, without evaluating any Lua code."""

import hashlib
import re

TOKEN = re.compile(
    r"""(?:\s+|--[^\n]*)|(?P<text>'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*")"""
    r"""|(?P<word>[\w.]+)|(?P<symbol>.)""", re.S)
LONG = re.compile(r'\[(=*)\[.*?\]\1\]', re.S)


def metadata(text):
    tokens = iter(t for t in TOKEN.finditer(LONG.sub('""', text)) if t.lastgroup)
    value = next(tokens)
    if value[0] != 'return':
        raise ValueError('Expected a literal table')

    def parse(t):
        if t.lastgroup == 'text':
            return t[0][1:-1]
        if t.lastgroup == 'word':
            return t[0]
        if t[0] != '{':
            raise ValueError('Unexpected token ' + t[0])
        fields = {}
        items = []
        current = next(tokens)
        while current[0] != '}':
            key = None
            if current[0] == '[':
                key = parse(next(tokens))
                if next(tokens)[0] != ']' or next(tokens)[0] != '=':
                    raise ValueError('Expected a keyed value')
                current = next(tokens)
            elif current.lastgroup == 'word' and current[0] not in ('true', 'false', 'nil'):
                key = current[0]
                if next(tokens)[0] != '=':
                    raise ValueError('Expected an assignment after ' + key)
                current = next(tokens)
            val = parse(current)
            if key is None:
                items.append(val)
            else:
                fields[key] = val
            current = next(tokens)
            if current[0] in (',', ';'):
                current = next(tokens)
        if items and fields:
            raise ValueError('Unexpected mixed table')
        return items or fields

    data = parse(next(tokens))
    if next(tokens, None) is not None:
        raise ValueError('Unexpected expression after table')
    return data


def inventory(root):
    documents = {}
    digest = hashlib.sha256()
    for path in sorted(root.rglob('*.lua'), key=lambda p: p.as_posix()):
        source = path.read_text(encoding='utf-8-sig')
        key = path.relative_to(root).as_posix()[:-4]
        digest.update(key.encode() + b'\0' + source.encode() + b'\0')
        try:
            documents[key] = metadata(source)
        except (StopIteration, ValueError) as error:
            raise ValueError(f'{key}: {error}') from error
    return documents, digest.hexdigest()


def entry_points(root):
    api = root / 'src/api'
    lua = (api / 'l_math.lua').read_text(encoding='utf-8-sig')
    digest = hashlib.sha256(lua.encode())
    exports = {}
    enums = {}
    blocks = {}
    for path in sorted(api.glob('*.c'), key=lambda p: p.as_posix()):
        text = path.read_text(encoding='utf-8-sig')
        digest.update(path.name.encode() + b'\0' + text.encode() + b'\0')
        module = path.stem[2:]
        for match in re.finditer(r'^(?:static )?const luaL_Reg lovr(\w*)\[\]\s*=\s*\{(.*?)^\};', text, re.M | re.S):
            owner = match[1]
            if owner.lower() == module or owner.endswith('Module'):
                owner = module
            for key, symbol in re.findall(r'\{\s*"(\w+)"\s*,\s*(\w+)', match[2]):
                if not key.startswith('_'):
                    exports[owner, key] = symbol
        for base in ('Shape', 'Joint'):
            values = text.partition('#define lovr' + base + ' \\')[2].partition('\n\n')[0]
            for key, symbol in re.findall(r'\{\s*"(\w+)"\s*,\s*(\w+)', values):
                exports[base, key] = symbol
        for match in re.finditer(r'^StringEntry lovr(\w+)\[\] = \{(.*?)^\};', text, re.M | re.S):
            enums[match[1]] = re.findall(r'ENTRY\("(.+?)"\)', match[2])
        for match in re.finditer(r'^(?:static )?int (\w+)\(lua_State\* L\)\s*\{(.*?)^\}', text, re.M | re.S):
            blocks[match[1]] = match[2]
    for owner, name in re.findall(r'function (vector|quaternion)\.(\w+)\(', lua):
        if not name.startswith('_'):
            exports[owner, name] = ''
    return exports, enums, blocks, digest.hexdigest()


def location(path):
    parts = path.split('/')
    return (parts[-2] if len(parts) > 1 else '', parts[-1])
