"""Replay the V4 API samples from a built LuaLS server checkout."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.parse import unquote, urlsplit

from apply import HERE, PACKAGES, read_source, tree


SAMPLES = json.loads((HERE / 'samples.json').read_text('utf-8'))
INDEX = {item['name']: item for item in PACKAGES}


def examples(name, library, full):
    if full:
        api = (library / 'X4FFIAPI.lua').read_text('utf-8-sig')
        functions = re.findall(r'^function (C\.\w+)\(', api, re.M)
        if len(functions) != 1938 or len(set(functions)) != 1938:
            raise ValueError('Expected 1938 distinct X4 FFI functions')
        return [], functions
    if name == 'LuaPlayerYT':
        return [], [
            'Batch.render', 'buttons.read', 'Color.new', 'Image.load',
            'intraFont.load', 'LUA.print', 'PMP.getTimeCode', 'screen.clear',
            'sound.play', 'System.rename', 'timer.create',
        ]
    if name == 'X4':
        return [], [SAMPLES[name], 'ConvertStringTo64Bit', 'GetBuildSlotDuration']
    target = SAMPLES[name]
    if '/' not in target:
        return [], [target]
    source, field = target.split('/', 1)
    if source.startswith('#'):
        lines = ['---@type ' + source[1:], 'local api']
    elif source.endswith('(64)'):
        lines = [f"local api = require('{source[:-4]}')(64)"]
    else:
        lines = [f"local api = require('{source}')"]
    return lines, ['api' + ('' if field.startswith(':') else '.') + field]


class Client:
    def __init__(self, proc):
        self.proc = proc
        self.serial = 0

    def send(self, **payload):
        body = json.dumps({'jsonrpc': '2.0', **payload}).encode()
        self.proc.stdin.write(b'Content-Length: %d\r\n\r\n' % len(body) + body)
        self.proc.stdin.flush()

    def request(self, method, **params):
        self.serial += 1
        self.send(id=self.serial, method=method, params=params)
        while True:
            length = 0
            while True:
                line = self.proc.stdout.readline()
                if not line:
                    raise RuntimeError('Unexpected end of server output')
                if not line.strip():
                    break
                if line.lower().startswith(b'content-length:'):
                    length = int(line.split(b':')[1])
            msg = json.loads(self.proc.stdout.read(length))
            if 'method' in msg:
                if 'id' in msg:
                    self.send(id=msg['id'], result=None)
                continue
            if 'error' in msg or msg.get('id') != self.serial:
                raise RuntimeError(msg)
            return msg.get('result')


def definition_matches(library, symbol, definitions, cache, full):
    for location in definitions:
        uri = location.get('targetUri') or location['uri']
        parts = urlsplit(uri)
        if parts.scheme != 'file':
            continue
        path = unquote(parts.path)
        if os.name == 'nt' and re.match(r'^/[a-zA-Z]:/', path):
            path = path[1:]
        file = Path(path).resolve()
        if not file.is_relative_to(library):
            continue
        if not full:
            return True
        if file not in cache:
            cache[file] = file.read_text('utf-8-sig').splitlines()
        position = location.get('targetSelectionRange') or location['range']
        if 'function ' + symbol + '(' in cache[file][position['start']['line']]:
            return True
    return False


def probe(client, document, library, line, symbol, full, cache):
    def query(method, column):
        return client.request('textDocument/' + method, textDocument=document,
                              position={'line': line, 'character': column})

    sig = query('signatureHelp', len(symbol) + 1) or {}
    definitions = query('definition', len(symbol) - 1) or []
    if not sig.get('signatures') or not definition_matches(library, symbol, definitions, cache, full):
        return False
    if full:
        return True
    hover = query('hover', len(symbol) - 1) or {}
    start = max(symbol.rfind('.'), symbol.rfind(':')) + 1
    response = query('completion', start + 1) or []
    items = response['items'] if isinstance(response, dict) else response
    return bool(hover.get('contents')) and any(
        item['label'].split('(')[0] == symbol[start:] for item in items
    )


def run_client(proc, folder, library, prefix, functions, full):
    client = Client(proc)
    text = '\n'.join(prefix + [fn + '(...)' for fn in functions]) + '\n'
    file = folder / 'consumer.lua'
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    capabilities = {'textDocument': {
        'hover': {'contentFormat': ['markdown']},
        'definition': {'linkSupport': True}, 'diagnostic': {}, 'signatureHelp': {},
    }}
    client.request('initialize', processId=os.getpid(), rootUri=folder.as_uri(),
                   capabilities=capabilities)
    client.send(method='initialized', params={})
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })
    client.request('textDocument/diagnostic', textDocument=document)
    cache = {}
    failed = [fn for line, fn in enumerate(functions, len(prefix))
              if not probe(client, document, library, line, fn, full, cache)]
    client.request('shutdown')
    client.send(method='exit', params={})
    proc.stdin.close()
    if proc.wait(10):
        raise RuntimeError('Server shutdown failed')
    return failed


def check(executable, addons, work, name, full=False):
    package = INDEX[name]
    base = work / name / ('ffi' if full else 'api')
    workspace = base / 'client'
    workspace.mkdir(parents=True)
    library = (addons / name / 'library').resolve()
    settings = json.loads((library.parent / 'config.json').read_text('utf-8-sig')).get('settings', {})
    config = {key[4:]: v for key, v in settings.items()
              if key.startswith(('Lua.runtime.', 'Lua.workspace.preload'))}
    config['workspace.library'] = [str(library)] + [
        str(addons / dep / 'library') for dep in package['dependencies']
    ]
    (workspace / '.luarc.json').write_text(json.dumps(config), encoding='utf-8')
    prefix, functions = examples(name, library, full)
    command = [str(executable), '--mem-limit=2', '--logpath=' + str(base)]
    with subprocess.Popen(command, stdin=subprocess.PIPE, stdout=subprocess.PIPE) as proc:
        try:
            failed = run_client(proc, workspace, library, prefix, functions, full)
        finally:
            if proc.poll() is None:
                proc.terminate()
    print(name, 'FFI' if full else 'API', 'FAIL' if failed else 'OK',
          ' '.join(failed[:8]), flush=True)
    return not failed


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('addons', type=Path)
    parser.add_argument('names', nargs='*')
    args = parser.parse_args()
    root = Path.cwd()
    executable = root / 'bin' / ('luals.exe' if os.name == 'nt' else 'luals')
    if not executable.is_file():
        parser.error('Run from a built LuaLS v4 server checkout.')
    addons = args.addons.resolve()
    selected = list(dict.fromkeys(args.names or INDEX))
    if set(selected) - INDEX.keys():
        parser.error('Unknown package name.')
    required = set(selected)
    for name in selected:
        required.update(INDEX[name]['dependencies'])
    for name in required:
        item = INDEX[name]
        if tree(read_source(addons / name, item, True)) != item['after']:
            parser.error('Output differs from manifest for ' + name)
    (root / 'tmp').mkdir(exist_ok=True)
    ok = True
    with tempfile.TemporaryDirectory(dir=root / 'tmp', prefix='addon-playback-') as folder:
        for name in selected:
            ok = check(executable, addons, Path(folder), name) and ok
            if name == 'X4':
                ok = check(executable, addons, Path(folder), name, full=True) and ok
    return 0 if ok else 1


if __name__ == '__main__':
    raise SystemExit(main())
