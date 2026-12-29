"""From a built LuaLS checkout, run python /path/to/v4/tests/check.py [packages ...]."""

import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile

import collections_api
import hosts
from consumer import USAGE, check_invalid, check_usage, check_values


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


def manifest(path):
    return json.loads((path / 'config.json').read_text('utf-8-sig'))


def save_config(folder, config):
    (folder / '.luarc.json').write_bytes((json.dumps(config, indent=2) + '\n').encode())


def scan(binary, sources, name, root, dependencies):
    import shutil

    folder = root / 'declarations'
    shutil.copytree(sources / name / 'library', folder)
    package = manifest(sources / name)
    for feature, options in package.get('features', {}).items():
        if options.get('default') is True:
            for i, path in enumerate(options.get('library', [])):
                shutil.copytree(sources / name / path, folder / f'feature-{feature}-{i}')
    settings = package.get('settings', {})
    config = {k.removeprefix('Lua.'): v for k, v in settings.items()
              if k.startswith(('Lua.runtime.', 'Lua.workspace.preload'))}
    config['workspace.library'] = [str(sources / dep / 'library') for dep in dependencies]
    save_config(folder, config)
    report = subprocess.run([binary, 'check', folder, '--json'], capture_output=True, timeout=120)
    if not report.stdout:
        raise RuntimeError(report.stderr.decode(errors='replace'))
    diagnostics = json.loads(report.stdout)
    count = len(list(folder.rglob('*.lua')))
    if report.returncode or diagnostics['count'] or diagnostics['files'] != count:
        raise ValueError(f'{name}: expected {count} clean declarations, got {str(diagnostics)[:1200]}')
    return count


def run_tests(client, folder, name, globals_option):
    def open_sample(stem, lines):
        file = folder / (stem + '.lua')
        text = '\n'.join(lines) + '\n'
        file.write_bytes(text.encode())
        document = {'uri': file.as_uri()}
        client.send(method='textDocument/didOpen', params={
            'textDocument': dict(document, languageId='lua', text=text, version=1),
        })
        issues = client.request('textDocument/diagnostic', textDocument=document)['items']

        def query(method, line, column):
            return client.request('textDocument/' + method, textDocument=document,
                                  position={'line': line, 'character': column}) or {}

        return query, issues

    if name == 'lovr' and globals_option is False:
        check_invalid(open_sample, 'no_globals', [
            ('local v = vector(1, 2, 3)', None),
            ('local m = lovr.math.newMat4()', None),
            ('local compat = vec3()', 'undefined-global'),
            ('local compatQuat = Quat()', 'undefined-global'),
            ('local compatMatrix = mat4()', 'undefined-global'),
        ])
        return
    if name == 'penlight' and not globals_option:
        check_invalid(open_sample, 'defaults', [
            ("local list = require 'pl.List'", None),
            ("local size = list({1, 2}):len()", None),
            ("local unconfigured = List()", 'undefined-global'),
        ])
        return
    check_usage(open_sample, check_invalid, name)
    if name in hosts.ENTRY_POINTS:
        lines = hosts.ENTRY_POINTS[name].splitlines()
        if name == 'lovr':
            query, issues = open_sample('entry_points', lines)
            check_values(query, issues, lines, {
                'bootConfig': 'Lovr.Callbacks.Conf.T', 'defaultGlobals': 'boolean',
                'windowWidth': 'number', 'frameTime': 'number', 'framePass': 'Pass',
                'frameWidth': 'number', 'mouseButton': 'number', 'previous': 'string | nil',
                'statusCode': 'number | nil', 'versionMajor': 'number',
            }, name)
        else:
            check_invalid(open_sample, 'entry_points', [(line, None) for line in lines])
    if name == 'fivem':
        hosts.check_fivem(client, folder)
    if name == 'garrysmod':
        hosts.check_gmod_insert(client, folder)
    if name in ('luafilesystem', 'penlight'):
        collections_api.check_lfs(open_sample, name)
    if name == 'penlight':
        collections_api.check_penlight_arrays(open_sample)
        collections_api.check_penlight_lists(open_sample)
        collections_api.check_penlight_maps(open_sample)
        collections_api.check_penlight_collections(open_sample)
        collections_api.check_bulk_arrays(open_sample, name)
        collections_api.check_penlight(client, folder)


def consume(binary, sources, name, root, dependencies, globals_option=None):
    folder = root / ('globals' if globals_option is not None else 'client')
    folder.mkdir(parents=True)
    options = {p: {'path': str(sources / p)} for p in [name, *dependencies]}
    if globals_option is not None:
        options[name]['features'] = {'globals': globals_option}
    save_config(folder, {'workspace.addons': [name], 'workspace.addonOptions': options})
    capabilities = {'textDocument': {
        'hover': {'contentFormat': ['markdown']},
        'definition': {'linkSupport': True}, 'diagnostic': {}, 'signatureHelp': {},
    }}
    with subprocess.Popen([binary, '--mem-limit=2', '--logpath=' + str(root)],
                          stdin=subprocess.PIPE, stdout=subprocess.PIPE) as proc:
        try:
            client = Client(proc)
            client.request('initialize', processId=os.getpid(), rootUri=folder.as_uri(),
                           capabilities=capabilities)
            client.send(method='initialized', params={})
            run_tests(client, folder, name, globals_option)
            client.request('shutdown')
            client.send(method='exit', params={})
            proc.stdin.close()
            if proc.wait(10):
                raise RuntimeError('Server shutdown failed')
        finally:
            if proc.poll() is None:
                proc.terminate()
                proc.wait(10)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path, default=Path(__file__).resolve().parents[1] / 'packages')
    parser.add_argument('names', nargs='*')
    args = parser.parse_args()
    names = args.names or list(USAGE)
    if not set(names) <= USAGE.keys():
        parser.error('No consumer test for ' + ', '.join(sorted(set(names) - USAGE.keys())))
    binary = Path.cwd() / 'bin' / ('luals.exe' if os.name == 'nt' else 'luals')
    if not binary.is_file():
        parser.error('Run from a built LuaLS checkout.')
    sources = args.source.resolve()
    base = Path.cwd() / 'tmp'
    base.mkdir(exist_ok=True)
    failures = []
    with tempfile.TemporaryDirectory(dir=base) as work:
        os.environ['LUALS_ADDON_DIR'] = str(Path(work) / 'cache')
        os.environ['LUALS_SESSION_DIR'] = str(Path(work) / 'sessions')
        for name in dict.fromkeys(names):
            root = Path(work) / name
            deps = manifest(sources / name).get('dependencies', [])
            try:
                count = scan(binary, sources, name, root, deps)
                consume(binary, sources, name, root, deps)
                if name == 'penlight':
                    consume(binary, sources, name, root, deps, True)
                if name == 'lovr':
                    consume(binary, sources, name, root, deps, False)
                print(f'{name}: {count} declarations and consumer tests passed', flush=True)
            except (ValueError, RuntimeError) as error:
                print(f'{name}: {error}', flush=True)
                failures.append(name)
    if failures:
        raise SystemExit('Failed: ' + ', '.join(failures))


if __name__ == '__main__':
    main()
