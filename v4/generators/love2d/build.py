"""Rebuild the declarations from a LÖVE 11.5 checkout and the maintained signatures."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
from exports import extract


HERE = Path(__file__).resolve().parent
ENUMS = {
    'PixelFormat':'PixelFormat',
    'Audio::DistanceModel':'DistanceModel', 'Effect::Type':'EffectType', 'Filter::Type':'FilterType',
    'Source::Type':'SourceType', 'Source::Unit':'TimeUnit', 'Compressor::Format':'CompressedDataFormat',
    'EncodeFormat':'EncodeFormat', 'ContainerType':'ContainerType', 'HashFunction::Function':'HashFunction',
    'File::Mode':'FileMode', 'File::BufferMode':'BufferMode', 'Filesystem::FileType':'FileType',
    'TrueTypeRasterizer::Hinting':'HintingMode', 'Canvas::MipmapMode':'MipmapMode',
    'StencilAction':'StencilAction', 'CompareMode':'CompareMode', 'Font::AlignMode':'AlignMode',
    'Graphics::DrawMode':'DrawMode', 'Graphics::ArcMode':'ArcType', 'Graphics::BlendMode':'BlendMode',
    'Graphics::BlendAlpha':'BlendAlphaMode', 'Graphics::LineStyle':'LineStyle', 'Graphics::LineJoin':'LineJoin',
    'Graphics::Feature':'GraphicsFeature', 'Graphics::SystemLimit':'GraphicsLimit', 'Graphics::StackType':'StackType',
    'ParticleSystem::AreaSpreadDistribution':'AreaSpreadDistribution', 'ParticleSystem::InsertMode':'ParticleInsertMode',
    'TextureType':'TextureType', 'Texture::FilterMode':'FilterMode', 'Texture::WrapMode':'WrapMode',
    'IndexDataType':'IndexDataType', 'Usage':'SpriteBatchUsage', 'PrimitiveType':'MeshDrawMode',
    'AttributeStep':'VertexAttributeStep', 'DataType':'VertexAttributeType', 'CullMode':'CullMode',
    'Winding':'VertexWinding', 'FormatHandler::EncodedFormat':'ImageFormat',
    'Joystick::Hat':'JoystickHat', 'Joystick::GamepadAxis':'GamepadAxis',
    'Joystick::GamepadButton':'GamepadButton', 'Joystick::InputType':'JoystickInputType',
    'Keyboard::Key':'KeyConstant', 'Keyboard::Scancode':'Scancode', 'Transform::MatrixLayout':'MatrixLayout',
    'Cursor::SystemCursor':'CursorType', 'System::PowerState':'PowerState',
    'Window::FullscreenType':'FullscreenType', 'Window::MessageBoxType':'MessageBoxType',
    'Window::DisplayOrientation':'DisplayOrientation',
}


def enums(root):
    result = {}
    pattern = r'StringMap<([\w:]+),[^\n]+::Entry \S+\[\]\s*=\s*\{([\s\S]*?)\n\};'
    for f in sorted((root / 'src/modules').glob('*/*.cpp')) + [root / 'src/common/pixelformat.cpp']:
        for name, entries in re.findall(pattern, f.read_text(encoding='utf-8')):
            if name not in ENUMS:
                continue
            values = re.findall(r'^\s*\{\s*("(?:\\.|[^"\\])*")', entries, re.M)
            if not values or name in result:
                raise ValueError(f'Check {name} in {f}')
            result[name] = list(dict.fromkeys(values))
    if ENUMS.keys() - result.keys():
        raise ValueError('Missing enum tables: '+str(ENUMS.keys() - result.keys()))
    return '\n\n'.join('---@alias love.'+alias+'\n'+'\n'.join('---| '+v for v in result[name])
                       for name, alias in sorted(ENUMS.items(), key=lambda item:item[1]))


def qualify(text):
    def expand(m):
        name = m[0]
        return {'n':'number', 's':'string', 'b':'boolean', 'i':'integer', 't':'table',
                'a':'any', 'f':'function', 'u':'userdata'}.get(name, 'love.'+name if name[0].isupper() else name)
    return re.sub(r"(?<!['\w])([A-Za-z]\w*)(?!['\w])", expand, text)


def signatures():
    api = defaultdict(lambda: defaultdict(list))
    for path in sorted(HERE.glob('*.api')):
        owner = None
        for lineno, line in enumerate(path.read_text(encoding='utf-8').splitlines(), 1):
            line = line.strip()
            if not line or line.startswith('#'):
                continue
            if line.startswith('[') and line.endswith(']'):
                owner = line[1:-1]
                continue
            if not owner:
                raise ValueError(f'{path}:{lineno}: no section')
            left, _, right = line.partition(' -> ')
            name, *args = left.split()
            params = []
            for arg in args:
                key, typ = arg.split(':', 1)
                if key.endswith('?'):
                    key, typ = key[:-1], typ+'?'
                params.append((key, qualify(typ.removesuffix('?')), typ.endswith('?')))
            sig = params, qualify(right)
            if sig in api[owner][name]:
                raise ValueError(f'Duplicate {owner}.{name} at {path}:{lineno}')
            api[owner][name].append(sig)
    return api


def validate(db, api):
    problems = []
    owners = db['modules'] | db['classes']
    for name in sorted(owners.keys() | api.keys()):
        names = owners.get(name, {}).get('methods', {}).keys() | db['lua'].get(name, {}).keys()
        public = {m for m in names if not m.startswith('_') and m != 'poll_i'}
        actual = set(api[name])
        if name not in owners or actual != public:
            problems.append(f'{name}: missing {sorted(public-actual)}, extra {sorted(actual-public)}')
    if problems:
        raise ValueError('\n'.join(problems))


def declaration(owner, method, sigs):
    params, returns = sigs[0]
    lines = []
    for other, result in sigs[1:]:
        args = ', '.join(k+('?' if opt else '')+': '+t for k, t, opt in other)
        if owner[0].isupper():
            args = 'self: love.'+owner+(', '+args if args else '')
        if result and (',' in result or result.startswith('...')):
            result = '('+result+')'
        lines.append('---@overload fun('+args+')'+(': '+result if result else ''))
    for name, typ, optional in params:
        lines.append('---@param '+name+('?' if optional else '')+' '+typ)
    if returns:
        lines.append('---@return '+returns)
    sep = ':' if owner[0].isupper() else '.'
    lines.append('function '+owner+sep+method+'('+', '.join(k for k, _, _ in params)+') end')
    return '\n'.join(lines)


def render(root, out, check=False):
    db = extract(root)
    api = signatures()
    validate(db, api)
    result = {}
    result['types'] = enums(root)+'\n\n'+'\n\n'.join(
        f.read_text(encoding='utf-8').strip() for f in sorted(HERE.glob('*.types')))
    for name in sorted(db['modules']):
        init = name+' = {}'
        if name == 'love':
            init = '---@class love\n'+(HERE/'callbacks.txt').read_text(encoding='utf-8').strip()+'\n'+init
        result[name.replace('.', '/')] = '\n\n'.join([init]+[
            declaration(name, method, sigs) for method, sigs in sorted(api[name].items())]+['return '+name])
    groups = defaultdict(list)
    for name, cls in sorted(db['classes'].items()):
        base = cls['base']
        header = '---@class love.'+name+(': love.'+base if base else '')
        if name == 'Transform':
            header += '\n---@operator mul(love.Transform): love.Transform'
        groups[(cls.get('module') or 'love').split('.')[-1]].append('\n\n'.join([
            header+'\nlocal '+name+' = {}']+[
            declaration(name, method, sigs) for method, sigs in sorted(api[name].items())]))
    for group, parts in groups.items():
        result['objects/'+group] = '\n\n'.join(parts)
    paths = {out/(key+'.lua') for key in result}
    extras = set(out.rglob('*.lua')) - paths
    if extras:
        raise ValueError('Review obsolete files: '+str(extras))
    for key, lines in result.items():
        p = out/(key+'.lua')
        data = ('---@meta\n\n'+lines.rstrip()+'\n').replace('\n','\r\n').encode('utf-8')
        if check:
            if not p.is_file() or p.read_bytes() != data:
                raise SystemExit(f'Regenerate {p}')
        else:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(data)
    print(len(db['modules']), 'modules,',len(db['classes']), 'types,',
          sum(map(len, api.values())), 'public functions and methods,',len(paths), 'files')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('root', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    render(args.root, args.output, args.check)
