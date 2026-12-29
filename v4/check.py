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
STDLIB = json.loads((HERE / 'stdlib.json').read_text('utf-8'))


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


def check_manifest(client, folder, path):
    text = """fx_version 'cerulean'
client_scripts { 'main.lua', 'ui.lua' }
custom_key 'value' { enabled = true }
data_file 'HANDLING_FILE' 'handling.meta'
fx_version(123)
custom_key(false)
"""
    file = folder / path
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })
    result = client.request('textDocument/diagnostic', textDocument=document)
    codes = sorted((d['range']['start']['line'], d['code']) for d in result['items'])
    if path == 'client.lua':
        expected = [(i, 'undefined-global') for i in range(6)]
        if codes != expected:
            raise ValueError(f'Manifest names leaked into {path}: {codes}')
        return
    if codes != [(4, 'type-param-mismatch'), (5, 'type-param-mismatch')]:
        raise ValueError(f'Unexpected {path} diagnostics: {codes}')
    position = {'line': 0, 'character': 3}
    hover = client.request('textDocument/hover', textDocument=document, position=position)
    if not hover or 'version: string' not in hover['contents']['value']:
        raise ValueError(f'Unexpected {path} hover: {hover}')
    definitions = client.request('textDocument/definition', textDocument=document, position=position)
    if not definitions or len(definitions) != 1 or not (
            definitions[0].get('targetUri') or definitions[0]['uri']).endswith('/cfx-runtime/manifest.lua'):
        raise ValueError(f'Unexpected {path} definition: {definitions}')
    result = client.request('textDocument/completion', textDocument=document, position=position)
    items = result.get('items', []) if isinstance(result, dict) else result
    if not any(item['label'].split('(')[0] == 'fx_version' for item in items or []):
        raise ValueError(f'Missing fx_version completion in {path}')
    for line, name, expected in ((4, 'fx_version', 'version: string'), (5, 'custom_key', 'value: string')):
        help_ = client.request('textDocument/signatureHelp', textDocument=document,
                               position={'line': line, 'character': len(name) + 1})
        if not help_ or not any(expected in s['label'] for s in help_['signatures']):
            raise ValueError(f'Unexpected {path} signature for {name}: {help_}')


def check_fivem(client, folder):
    for path in ('fxmanifest.lua', 'resources/[cars]/demo/__resource.lua', 'client.lua'):
        check_manifest(client, folder, path)
    text = """local stopped = false
local field = stopped?.child.id
local index = stopped?[1]
local call = stopped?()
local method = stopped?:run()
local invalid = stopped.id
local player = { name = 'Ada', score = 42 }
local name, score in player
local result = score
local CreateThread, CreateThreadNow in Citizen
CreateThread(function() end)
CreateThreadNow(function() end)
"""
    file = folder / 'chains.lua'
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })
    result = client.request('textDocument/diagnostic', textDocument=document)
    errors = [(item['range']['start']['line'], item.get('code')) for item in result['items']
              if item.get('severity') == 1 or item.get('code') == 'type-not-indexable']
    if errors != [(5, 'type-not-indexable')]:
        raise ValueError(f'Unexpected FiveM optional chain diagnostics: {errors}')
    for line in range(1, 5):
        hover = client.request('textDocument/hover', textDocument=document,
                               position={'line': line, 'character': 6})
        if not hover or 'false' not in hover['contents']['value']:
            raise ValueError(f'Expected false on line {line + 1}, got {hover}')
    position = {'line': 7, 'character': 14}
    hover = client.request('textDocument/hover', textDocument=document,
                           position={'line': 8, 'character': 16})
    if not hover or '42' not in hover['contents']['value']:
        raise ValueError(f'Expected the unpacked score, got {hover}')
    definitions = client.request('textDocument/definition', textDocument=document,
                                 position=position)
    if not any((d.get('targetSelectionRange') or d['range'])['start']['line'] == 6
               for d in definitions or []):
        raise ValueError(f'Missing unpacked field definition: {definitions}')
    choices = client.request('textDocument/completion', textDocument=document,
                             position=position)
    items = choices['items'] if isinstance(choices, dict) else choices
    labels = {item['label'] for item in items}
    if 'score' not in labels or 'name' in labels:
        raise ValueError(f'Unexpected unpacking completions: {labels}')
    for line, name in enumerate(('CreateThread', 'CreateThreadNow'), 10):
        help_info = client.request('textDocument/signatureHelp', textDocument=document,
                                   position={'line': line, 'character': len(name) + 1})
        if not help_info or 'handler' not in help_info['signatures'][0]['label']:
            raise ValueError(f'Missing {name} signature: {help_info}')
        definitions = client.request('textDocument/definition', textDocument=document,
                                     position={'line': 9, 'character': text.splitlines()[9].index(name) + 1})
        if not any((d.get('targetUri') or d['uri']).endswith('/cfx-runtime/citizen.lua')
                   for d in definitions or []):
            raise ValueError(f'Missing {name} declaration: {definitions}')


def check_displays(client, folder, library):
    esp32 = library.parent.name == 'nodemcu-esp32'
    bus_type = 'busmaster' if esp32 else 'integer'
    lines = ['local bus = spi.master(spi.HSPI)' if esp32 else 'local bus = 1']
    calls = []
    models = {}
    for module in ('u8g2', 'ucg'):
        source = (library / f'{module}.lua').read_text('utf-8-sig').splitlines()
        fields = {}
        for row, declaration in enumerate(source):
            match = re.match(r'---@field ([a-z0-9_]+) ', declaration)
            if match and not match[1].startswith('font_'):
                fields[match[1]] = row
        models[module] = fields
        for model, row in fields.items():
            i2c = '_i2c_' in model
            args = '0, 0x3c' if i2c else 'bus, 2, 3'
            lines.append('do')
            calls.append((len(lines), module, model, row, i2c))
            lines.extend([f'local screen = {module}.{model}({args})',
                          'screen:drawPixel(1, 2)', 'end'])
    expected = {'u8g2': 122 if esp32 else 123, 'ucg': 10}
    if {name: len(fields) for name, fields in models.items()} != expected:
        raise ValueError('Unexpected NodeMCU display inventory')
    if ('sh1122_i2c_256x64' in models['u8g2']) == esp32:
        raise ValueError('Unexpected SH1122 model for this firmware')
    if esp32 and not {'seps225_16x128x128_univision_hw_spi', 'ssd1331_18x96x64_univision_hw_spi',
                      'ssd1351_18x128x128_ilsoft_hw_spi'} <= models['ucg'].keys():
        raise ValueError('Missing ESP32 UCG bindings from the build configuration')

    callbacks = len(lines)
    lines.extend([
        'local a = u8g2.ssd1306_i2c_128x64_noname(function(line) end)',
        'local b = u8g2.ssd1306_128x64_noname(function(line) end)',
        'local c = u8g2.ssd1306_i2c_128x64_noname(0, 0x3c, function(line) end)',
        'local d = u8g2.ssd1306_128x64_noname(bus, 2, 3, nil, function(line) end)',
        'local bad = ucg.ili9341_18x240x320_hw_spi("invalid", 2, 3)',
        'u8g2.ssd1306_i2c_128x64_noname(0, 0x3c)',
    ])
    text = '\n'.join(lines) + '\n'
    file = folder / 'displays.lua'
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })

    def query(method, line, column):
        return client.request('textDocument/' + method, textDocument=document,
                              position={'line': line, 'character': column}) or {}

    def labels(line, column):
        result = query('completion', line, column)
        items = result.get('items', []) if isinstance(result, dict) else result
        return {item['label'].split('(')[0] for item in items}

    issues = client.request('textDocument/diagnostic', textDocument=document)['items']
    errors = sorted((item['range']['start']['line'], item.get('code')) for item in issues
                    if item.get('severity', 1) <= 2 and not item.get('tags'))
    if errors != [(callbacks + 4, 'type-param-mismatch'), (callbacks + 5, 'discard-returns')]:
        raise ValueError(f'Unexpected display diagnostics: {errors[:8]}')
    for line in range(callbacks, callbacks + 4):
        hover = query('hover', line, lines[line].index('(line)') + 2)
        if 'string | nil' not in hover.get('contents', {}).get('value', ''):
            raise ValueError(f'Unexpected framebuffer callback: {hover}')
    for line, module, model, row, i2c in calls:
        start = lines[line].index(model)
        if model == next(iter(models[module])):
            names = labels(line, start)
            if not models[module].keys() <= names or any('DisplayType' in name for name in names):
                raise ValueError(f'Unexpected {module} display completions')
        sig = query('signatureHelp', line, lines[line].index('(') + 1)
        signatures = [item['label'] for item in sig.get('signatures', [])]
        params = 'id: integer, address: integer' if i2c else f'bus: {bus_type}, cs: integer, dc: integer'
        if not any(params in label for label in signatures):
            raise ValueError(f'Wrong hardware signature for {model}: {signatures}')
        if module == 'u8g2' and not any('(cb_fn: function)' in label for label in signatures):
            raise ValueError(f'Missing callback-only signature for {model}')
        definitions = query('definition', line, start + 1)
        if not any((d.get('targetUri') or d['uri']).endswith(f'/library/{module}.lua')
                   and (d.get('targetSelectionRange') or d['range'])['start']['line'] == row
                   for d in definitions):
            raise ValueError(f'Missing model declaration for {model}')
        hover = query('hover', line, 6)
        if module + 'DispObj' not in hover.get('contents', {}).get('value', ''):
            raise ValueError(f'Wrong display type for {model}: {hover}')
        if 'drawPixel' not in labels(line + 1, len('screen:')):
            raise ValueError(f'Missing drawing methods for {model}')


def check_nodemcu(client, folder, library):
    esp32 = library.parent.name == 'nodemcu-esp32'
    lines = []
    calls = []
    constructors = []
    results = []
    missing = []

    def add(statement, filename=None, field=None, result=None):
        if filename:
            calls.append((len(lines), filename, field))
        if result:
            results.append((len(lines), result))
        lines.append(statement)

    def construct(statement, param, result):
        constructors.append((len(lines), param))
        add(statement, result=result)

    def module(name, var):
        add(f"local {var} = require '{name}'")

    module('bh1750', 'light')
    add('light.init(1, 2)', 'bh1750', 'init')
    add('light.read()', 'bh1750', 'read')
    add('local lux = light.getlux()', 'bh1750', 'getlux', 'number')
    add('bh1750.init(1, 2)', 'bh1750', 'init')
    module('ds18b20', 'thermometer')
    if esp32:
        add('thermometer:readTemp(function(values) end)', 'ds18b20', 'readTemp')
    else:
        add('thermometer:read_temp(function(values) end)', 'ds18b20', 'read_temp')
    module('ds3231', 'clock')
    if esp32:
        add('clock.init(1, 2)', 'ds3231', 'init')
    add('local second = clock.getTime()', 'ds3231', 'getTime', 'integer')
    module('HDC1000', 'humidity')
    module('lm92', 'sensor')
    if esp32:
        add('humidity.init(1, 2, false)', 'hdc1000', 'init')
        add('sensor.init(1, 2, 0x48)', 'lm92', 'init')
    else:
        add('humidity.setup(false)', 'hdc1000', 'setup')
        add('sensor.setup(0x48)', 'lm92', 'setup')
    module('imap', 'loaded')
    add('local ok = loaded', result='true')
    add('local body = imap.get_body()', 'imap', 'get_body', 'string')
    module('mcp23008', 'port')
    add('port.writeGPIO(port.HIGH)', 'mcp23008', 'writeGPIO')
    module('yeelink_lib', 'cloud')
    add("local dns = cloud.init('1', 2, 'key')", 'yeelink', 'init', 'false')
    add('local ip = yeelink_lib.getDNS()', 'yeelink', 'getDNS', 'string')
    if not esp32:
        module('bme280', 'bme')
        add('local env = bme.setup(0)', 'bme280', 'setup', 'bme280Obj')
        add('local native = bme280.setup()', 'bme280_c_module', 'setup', 'integer')
        module('cohelper', 'co')
        add('local success = co.exec(function() end)', 'cohelper', 'exec', 'boolean')
        module('fifo', 'queue')
        add('local q = queue.new()', 'fifo', 'new', 'fifo')
        add('q:queue(1)', 'fifo', 'queue')
        add('q:dequeue(function(value, last) end)', 'fifo', 'dequeue')
        module('ftpserver', 'ftp')
        add("ftp:open('user', 'pass')", 'ftpserver', 'open')
        module('telnet', 'remote')
        add('remote:open()', 'telnet', 'open')
        add('local loadFTP = node.LFS.ftpserver', result='function | nil')
        add('local loadTelnet = node.LFS.telnet', result='function | nil')
        add('local flashFTP = loadFTP and loadFTP()', result='FTP')
        add('local flashTelnet = loadTelnet and loadTelnet()', result='telnet')
        add('local running = FTP', result='FTP | nil')
        module('gossip', 'peers')
        add('peers.setConfig({ debug = true })', 'gossip', 'setConfig')
        module('httpserver', 'web')
        add('local srv = web.createServer(80, function(req, res)', 'httpserver', 'createServer', 'server')
        add('local url = req.url', result='string')
        add('res:finish("ok", 200)', 'httpserver', 'finish')
        add('end)')
        module('liquidcrystal', 'display')
        for backend in ('i2c4bit', 'gpio4bit', 'gpio8bit'):
            module('lc-' + backend, backend)
            construct(f'local bus_{backend} = {backend}({{ backlight = 3 }})', backend + 'Cfg', 'backend_obj')
        construct('local lcd = display(bus_i2c4bit)', 'backend_obj', 'lc')
        add('lcd:write("x", 1)', 'liquidcrystal', 'write')
        module('mcp23017', 'expand')
        construct('local ioport = expand(0x20, 0)', 'i2c_id', 'mcp17')
        add('ioport:setMode(ioport.GPA, 1, ioport.INPUT)', 'mcp23017', 'setMode')
        module('file_lfs', 'fs')
        add('local list = fs.list()', 'file_lfs', 'list', '[string]: integer')
        module('ads1115', 'ads')
        add('local dev = ads.ads1115(0, ads.ADDR_GND)', 'ads1115', 'ads1115', 'ads1x15Obj')
        add('dev:setting(1, 2, 3, 4)', 'ads1115', 'setting')
        add('dev:setting(1, 2, 3, 4, ads.COMP_1CONV, 1000, 2000)', 'ads1115', 'setting')

    undeclared = ['yeelink', 'FIFO', 'cohelper', 'gossip', 'httpserver', 'telnet',
                'file_lfs', 'mcp23017', 'lc_meta', 'i2c4bit_meta', 'gpio4bit_meta', 'gpio8bit_meta']
    if esp32:
        undeclared.append('ds18b20')
    for name in undeclared:
        missing.append(len(lines))
        add(f'local unexpected_{name} = {name}')
    text = '\n'.join(lines) + '\n'
    file = folder / 'modules.lua'
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })

    def query(method, line, column):
        return client.request('textDocument/' + method, textDocument=document,
                              position={'line': line, 'character': column})

    issues = client.request('textDocument/diagnostic', textDocument=document)['items']
    errors = [(item['range']['start']['line'], item.get('code')) for item in issues
              if item.get('severity', 1) <= 2 and not item.get('tags')]
    if sorted(errors) != [(line, 'undefined-global') for line in missing]:
        raise ValueError(f'Unexpected NodeMCU diagnostics: {errors}')
    for line, expected in results:
        hover = query('hover', line, 6)
        if not hover or expected not in hover['contents']['value'].partition(': ')[2]:
            raise ValueError(f'{lines[line]} expected {expected}, got {hover}')
    for line, param in constructors:
        sig = query('signatureHelp', line, lines[line].index('(') + 1)
        if not sig or not any(param in item['label'] for item in sig['signatures']):
            raise ValueError(f'Missing {param} in {lines[line]}')
    for line, filename, field in calls:
        start = lines[line].index(field + '(')
        sig = query('signatureHelp', line, start + len(field) + 1)
        if not sig or not sig['signatures']:
            raise ValueError(f'Missing signature for {lines[line]}')
        if field == 'setting' and len(sig['signatures']) != 2:
            raise ValueError('Expected conversion-ready and comparator signatures')
        definitions = query('definition', line, start + 1)
        if not any((d.get('targetUri') or d['uri']).endswith(f'/library/{filename}.lua')
                   for d in definitions or []):
            raise ValueError(f'{lines[line]} missing {filename} definition: {definitions}')
        choices = query('completion', line, start) or []
        items = choices['items'] if isinstance(choices, dict) else choices
        labels = {item['label'].split('(')[0] for item in items}
        if filename in ('hdc1000', 'lm92') and ('setup' if esp32 else 'init') in labels:
            raise ValueError(f'Unexpected {filename} API from the other firmware')
        if filename == 'ds18b20' and ('read_temp' if esp32 else 'readTemp') in labels:
            raise ValueError('Unexpected thermometer API from the other firmware')
        if filename == 'bme280' and 'baro' in labels:
            raise ValueError('Native bme280 methods leaked into the Lua module')
        if field not in labels:
            raise ValueError(f'Missing {field} completion for {lines[line]}')


def check_penlight(client, folder):
    modules = (
        'app array2d class compat comprehension config data Date dir file func input lapp '
        'lexer List luabalanced Map MultiMap operator OrderedMap path permute pretty seq '
        'Set sip stringio stringx tablex template test text types url utils xml'
    ).split()

    def sample(name, lines, results, methods):
        text = '\n'.join(lines) + '\n'
        file = folder / (name + '.lua')
        file.write_bytes(text.encode())
        document = {'uri': file.as_uri()}
        client.send(method='textDocument/didOpen', params={
            'textDocument': dict(document, languageId='lua', text=text, version=1),
        })

        def query(method, line, column):
            return client.request('textDocument/' + method, textDocument=document,
                                  position={'line': line, 'character': column}) or {}

        issues = client.request('textDocument/diagnostic', textDocument=document)['items']
        errors = [(item['range']['start']['line'], item.get('code')) for item in issues
                  if item.get('severity', 1) <= 2 and not item.get('tags')]
        if errors:
            raise ValueError(f'Unexpected diagnostics in {name}: {errors[:8]}')
        for variable, expected in results.items():
            line = next(j for j, s in enumerate(lines) if s.startswith('local ' + variable + ' '))
            hover = query('hover', line, len('local '))
            if f'local {variable}: {expected}\n' not in hover.get('contents', {}).get('value', ''):
                raise ValueError(f'{name} expected {variable} to be {expected}, got {hover}')
        for method, source in methods.items():
            line = next(j for j, s in enumerate(lines) if method + '(' in s)
            start = lines[line].index(method + '(')
            choices = query('completion', line, start)
            items = choices.get('items', []) if isinstance(choices, dict) else choices
            sig = query('signatureHelp', line, start + len(method) + 1)
            if not sig.get('signatures') or not any(item['label'].split('(')[0] == method for item in items):
                raise ValueError(f'Missing {method} completion or signature in {name}')
            definitions = query('definition', line, start + 1)
            if not any((d.get('targetUri') or d['uri']).endswith(f'/pl/{source}.lua')
                       for d in definitions):
                raise ValueError(f'Wrong {method} definition in {name}: {definitions}')
        if name == 'globals':
            for line, module in enumerate(modules):
                start = lines[line].index('= ') + 2
                definitions = query('definition', line, start)
                if not any((d.get('targetUri') or d['uri']).endswith('/pl/init.lua')
                           for d in definitions):
                    raise ValueError(f'Missing global declaration for {module}')

    sample('globals', [f'local ref{i} = {module}' for i, module in enumerate(modules)] + [
        'local n = tablex.size({})', 'local xs = List()', 'xs:append(1)', 'print(n)',
        'local derived = class(List)', 'local instance = derived()', 'local yes = xs:is_a(List)',
    ], {'n': 'integer', 'xs': 'pl.List<any>', 'instance': 'pl.Instance', 'yes': 'boolean'},
        {'size': 'tablex', 'append': 'List'})
    sample('entry', [
        "local loaded = require 'pl'", 'local xs = List({1, 2})', 'local copy = List(xs)',
        'local n = copy:append(3):len()',
    ], {'loaded': 'true', 'xs': 'pl.List<integer>', 'copy': 'pl.List<integer>', 'n': 'integer'}, {'append': 'List'})
    sample('direct', [
        "local List = require 'pl.List'", 'local xs = List()', 'local ys = List.new()',
        'local zs = xs:append(2)', "local tablex = { size = function() return 'own' end }",
        'local custom = tablex.size()',
    ], {'xs': 'pl.List<any>', 'ys': 'pl.List<any>', 'zs': 'pl.List<any>', 'custom': "'own'"}, {'append': 'List'})
    sample('isolated', [
        "local import = require 'pl.import_into'", 'local env, same = import()',
        'local n = env.tablex.size({})', 'local xs = same.List()', 'xs:append(1)',
        'local isolated, shadow = import(true)', 'local count = isolated.tablex.size({})',
        'local writes = shadow', "local first, second = import({file = 'own', utils = 1})",
        'local own = first.file', 'local util = second.utils', 'local other = second.tablex.size({})',
        "local p = require 'pl.import_into'()", 'local list = p.List({1})',
    ], {'n': 'integer', 'xs': 'pl.List<any>', 'count': 'integer', 'writes': 'table', 'own': "'own'",
        'util': 'pl.utils', 'other': 'integer', 'list': 'pl.List<integer>'}, {'size': 'tablex', 'append': 'List'})
    sample('maps', [
        'local m = Map({x = 1})', 'local copy = Map(m)', 'local keys = m:keys()',
        'local copySize = copy:len()',
        'local mm = MultiMap({x = {1, 2}})', 'local fromMap = MultiMap(m)',
        'local count = mm:len()', 'local multiCopy = MultiMap(mm)',
        'local ordered = OrderedMap()', "ordered:insert(1, 'x', 1)",
        'local inherited = ordered:is_a(Map)', 'local derived = class(Map)',
        'local instance = derived()',
    ], {'m': 'pl.Map<string, integer>', 'copy': 'pl.Map<string, integer>', 'copySize': 'integer',
        'keys': 'pl.List<string>', 'mm': 'pl.MultiMap<string, integer>',
        'fromMap': 'pl.MultiMap<string, integer>', 'multiCopy': 'pl.MultiMap<string, pl.List<integer>>',
        'count': 'integer',
        'ordered': 'pl.OrderedMap<any, any>', 'inherited': 'boolean', 'instance': 'pl.Instance'},
        {'keys': 'Map', 'len': 'Map', 'insert': 'OrderedMap'})
    sample('sets', [
        "local Set = require 'pl.Set'", "local Map = require 'pl.Map'",
        'local empty = Set()', 'local s = Set({1})', 'local copy = Set(s)',
        'local result = s + 2', 'local count = Set.len(result)', 'local map = Map(s)',
    ], {'empty': 'pl.Set<any>', 's': 'pl.Set<integer>', 'copy': 'pl.Set<integer>', 'result': 'pl.Set<integer>',
        'count': 'integer', 'map': 'pl.Map<integer, boolean>'}, {'len': 'Set'})
    sample('dates', [
        'local d = Date()', "local utc = Date('utc')", 'local copy = Date(d)',
        'local other = Date(2026, 12, 29, 10)', 'local localTime = utc:toLocal()',
        'local diff = other - d', 'local interval = Date.Interval(1)',
        'local minutes = interval:min()', 'local parser = Date.Format()',
        "local fmt = Date.Format('yyyy')", 'local rendered = fmt:tostring(d)',
    ], {'d': 'pl.Date', 'utc': 'pl.Date', 'copy': 'pl.Date', 'other': 'pl.Date',
        'localTime': 'pl.Date', 'diff': 'pl.Date.Interval', 'interval': 'pl.Date.Interval',
        'minutes': 'integer', 'parser': 'pl.Date.Format', 'fmt': 'pl.Date.Format',
        'rendered': 'string'}, {'toLocal': 'Date', 'min': 'Date', 'tostring': 'Date'})
    sample('classes', [
        "local env = require 'pl.import_into'()", 'local m = env.Map()',
        'local s = env.Set(m)', 'local count = env.Set.len(s)', 'local mm = env.MultiMap()',
        'local om = env.OrderedMap({x = 1})', 'local d = env.Date()',
    ], {'m': 'pl.Map<any, any>', 's': 'pl.Set<any>', 'count': 'integer', 'mm': 'pl.MultiMap<any, any>',
        'om': 'pl.OrderedMap<string, integer>', 'd': 'pl.Date'}, {'len': 'Set'})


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


def check_penlight_arrays(open_sample):
    lines = [
        "local tx = require 'pl.tablex'",
        "local List = require 'pl.List'",
        "local numbers = tx.new(3, function(i)",
        "    local index = i",
        "    return i",
        "end)",
        "local item = numbers[2]",
        "local records = tablex.new(2, function(i) return { id = i } end)",
        "local id = records[1].id",
        "local flags = tx.new(2, false)",
        "local flag = flags[1]",
        "local blank = tx.new(2)",
        "local nulls = tx.new(2, nil)",
        "local ints = tx.range(1, 3)",
        "local floats = tx.range(3, 1, -0.5)",
        "local fractional = List.range(0.5, 3, 0.5)",
        "local list = List.range(3)",
        "local whole = list:slice()",
        "local partial = list:slice(-2):chop(1)",
        "local chopped = whole:chop()",
        "local again = tx.removevalues(list, -1):append(9)",
        "local ranges = tx.sub(list, -1)",
        "local letters = { 'a', 'b' }",
        "local all = tx.sub(letters)",
        "local tail = tx.sub(letters, -1)",
        "local head = tx.sub(letters, nil, 1)",
        "local before = letters[1]",
        "local remove = tx.removevalues",
        "local trimmed = remove(letters, 1, -1)",
        "local remaining = letters[1]",
        "local output = trimmed[1]",
        "local empty = tx.removevalues({})",
        "local missing = empty[1]",
        "local clearable = { 1, 2 }",
        "tx.clear(clearable, 2)",
        "local cleared = clearable[2]",
        "---@param (readonly) src string[]",
        "local function read(src)",
        "    return tx.sub(src, -2)",
        "end",
    ]
    query, issues = open_sample('penlight_arrays', lines)
    check_values(query, issues, lines, dict(
        index='integer', item='integer', id='integer', flag='false',
        ints='pl.List<integer>', floats='pl.List<number>', fractional='pl.List<number>',
        whole='pl.List<integer>', partial='pl.List<integer>', chopped='pl.List<integer>',
        again='pl.List<integer>', ranges='pl.List<integer>',
        all='pl.List<string>', tail='pl.List<string>', head='pl.List<string>', before="'a'", remaining='string | nil',
        output="'a' | 'b' | nil", missing='nil', cleared='integer | nil',
    ), 'penlight arrays')

    invalid = [
        ("local tx = require 'pl.tablex'", None),
        ("local List = require 'pl.List'", None),
        ("local list = List{ 1, 2 }", None),
        ("local wrongSize = tx.new('two', false)", 'type-param-mismatch'),
        ("local wrongStep = tx.range(1, 2, 'half')", 'type-param-mismatch'),
        ("local wrongEnd = tx.sub({}, 1, 'end')", 'type-param-mismatch'),
        ("local wrongStart = list:slice('first')", 'type-param-mismatch'),
        ("list:chop(1, false)", 'type-param-mismatch'),
        ("list:slice_assign(1)", 'missing-parameter'),
        ("tx.removevalues(false)", 'type-param-mismatch'),
        ("---@param (readonly) src string[]", None),
        ("---@param (readonly) ls pl.List", None),
        ("local function modify(src, ls)", None),
        ("    tx.clear(src)", 'type-assign-mismatch'),
        ("    tx.removevalues(src, -1)", 'type-assign-mismatch'),
        ("    ls:clear()", 'type-assign-mismatch'),
        ("    ls:chop()", 'type-assign-mismatch'),
        ("end", None),
    ]
    check_penlight_errors(open_sample, 'penlight_invalid_arrays', invalid)


def check_penlight_errors(open_sample, name, invalid):
    _, issues = open_sample(name, [line for line, _ in invalid])
    expected = [(i, code) for i, (_, code) in enumerate(invalid, 1) if code]
    errors = sorted((item['range']['start']['line'] + 1, item['code']) for item in issues
                    if item.get('severity', 1) <= 2 and not item.get('tags'))
    if errors != expected:
        raise ValueError(f'{name} diagnostics: expected {expected}, got {errors}')


def check_penlight_lists(open_sample):
    lines = [
        "local L = require 'pl.List'",
        "local tx = require 'pl.tablex'",
        "local ints = L{1, 2}",
        "local copied = L.new(L(ints)):append(3):slice(-2):reverse()",
        "local last = copied[1]",
        "local records = L.new({{id=1}, {id=2}})",
        "local recordCopy = L(L.new(records))",
        "local field = recordCopy[1].id",
        "local filtered = ints:filter(function(x)",
        "    local candidate = x",
        "    return x > 0",
        "end)",
        "local labels = filtered:map(function(i)",
        "    local input = i",
        "    return tostring(i)",
        "end)",
        "local label = labels[1]",
        "local lengths = labels:map(function(v) return #v end)",
        "local pair = ints:map2(function(a, b)",
        "    local left = a",
        "    local right = b",
        "    return b .. tostring(a)",
        "end, labels)",
        "local paired = pair[1]",
        "local converted = L{1,2}:transform(function(n) return tostring(n) end)",
        "local missing = ints:map(function(i) return nil end)",
        "local padded = missing[1]",
        "local maybe = tx.imap(function(n) if n > 0 then return 'ok' end return nil end, ints)",
        "local alt = maybe[1]",
        "local nextItem = ints:iter()",
        "local current = nextItem()",
        "local iterate = L.iterate(labels)",
        "local word = iterate()",
        "local removed = labels:pop()",
        "local total = ints:reduce(function(a, b) return a + b end)",
        "local both = L({1, 2.5})",
        "local flags = L.new({true}):append(false)",
        "local parts = L.split('a b')",
        "local chars = L('ab')",
        "local names = dir.getfiles('.')",
        "local rows = stringx.splitlines('a')",
        "local pieces = stringx.split('a b')",
        "local keys = tx.keys({id=1})",
        "local values = tx.values({id=1})",
        "local strings = tx.sub({'a','b'},1):append('c')",
        "local plain = L()",
        "local untyped = L({})",
        "---@type pl.List",
        "local legacy",
        "legacy:append(false)",
        "local oldItem = legacy[1]",
        "---@type pl.List<string>",
        "local explicit",
        "local text = explicit:clone()[1]",
        "local seq = L.range(1,3)",
        "local el = seq[2]",
        "local cat = seq .. ints",
        "local endItem = cat[1]",
        "local mixedList = labels .. ints",
        "---@type pl.Class",
        "local klass = L",
        "---@param base pl.Class",
        "local function accept(base) end",
        "accept(L)",
    ]
    query, issues = open_sample('penlight_lists', lines)
    check_values(query, issues, lines, dict(
        copied='pl.List<integer>', last='integer', field='1 | 2',
        filtered='pl.List<integer>', candidate='integer', input='integer', label='string',
        lengths='pl.List<integer>', left='integer', right='string', paired='string',
        converted='pl.List<string>', padded='false', alt="'ok' | false",
        current='integer | nil', word='string | nil', removed='string | nil', total='integer | nil',
        both='pl.List<number>', flags='pl.List<boolean>', parts='pl.List<string>', chars='pl.List<string>',
        names='pl.List<string>', rows='pl.List<string>', pieces='pl.List<string>', keys='pl.List<string>',
        values='pl.List<integer>', strings='pl.List<string>', plain='pl.List<any>', untyped='pl.List<any>',
        oldItem='any', text='string', el='integer', endItem='integer', mixedList='pl.List<any>',
    ), 'penlight lists')

    invalid = [
        ("local L = require 'pl.List'", None),
        ("---@type pl.List<integer>", None),
        ("local xs", None),
        ("---@type pl.List<string>", None),
        ("local ys", None),
        ("xs[1] = 'bad'", 'type-assign-mismatch'),
        ("xs:append('bad')", 'type-param-mismatch'),
        ("xs:insert(1, false)", 'type-param-mismatch'),
        ("xs:put('bad')", 'type-param-mismatch'),
        ("xs:extend(ys)", 'type-param-mismatch'),
        ("xs:splice(1, ys)", 'type-param-mismatch'),
        ("xs:slice_assign(1, 2, ys)", 'type-param-mismatch'),
        ("local labels = L{1, 2}:map(function(i) return tostring(i) end)", None),
        ("labels:append(3)", 'type-param-mismatch'),
        ("local copy = L.new(ys)", None),
        ("copy:append(false)", 'type-param-mismatch'),
        ("local seq = tablex.range(1, 4)", None),
        ("seq:append('bad')", 'type-param-mismatch'),
    ]
    check_penlight_errors(open_sample, 'penlight_invalid_lists', invalid)


def check_penlight_maps(open_sample):
    lines = [
        "local M = require 'pl.Map'",
        "local scores = M{one=1, two=2}",
        "local key = scores:keys()[1]",
        "local value = scores:values()[1]",
        "local pair = scores:items()[1]",
        "local pairKey = pair[1]",
        "local pairValue = pair[2]",
        "local missing = scores:get('other')",
        "local indexed = scores['other']",
        "local selected = scores:getvalues({'one', 'missing'})",
        "local selectedItem = selected[1]",
        "local default = scores:setdefault('third',3)",
        "local updated = scores:update({total=6})",
        "scores:set('one', 4)",
        "scores:set('two', nil)",
        "scores['third'] = nil",
        "for k,v in scores:iter() do",
        "    local loopKey = k",
        "    local loopValue = v",
        "end",
        "local iter, state, first = scores:iter()",
        "local step = iter(state, first)",
        "local records = Map{[1]={id=1}, [2]={id=2}}",
        "local id = records:values()[1].id",
        "local copied = M(M(records))",
        "local copiedId = copied:values()[1].id",
        "local twice = M(M(scores))",
        "local copiedKey = twice:keys()[1]",
        "local copiedValue = twice:values()[1]",
        "local env = require 'pl.import_into'()",
        "local flags = env.Map{enabled=true}",
        "local enabled = flags:get('enabled')",
        "local inherited = scores:is_a(M)",
        "local empty = M()",
        "local blank = M({})",
        "---@type pl.Map",
        "local legacy",
        "legacy:set('key',1)",
        "legacy:set(1,'str')",
        "---@type pl.Map<integer, string>",
        "local typed",
        "local name = typed:get(1)",
        "local firstKey = typed:keys()[1]",
        "---@type table<string, boolean>",
        "local source",
        "local fromSource = M(source)",
    ]
    query, issues = open_sample('penlight_maps', lines)
    check_values(query, issues, lines, dict(
        scores='pl.Map<string, integer>', key='string', value='integer', pairKey='string', pairValue='integer',
        missing='integer | nil', indexed='integer | nil', selectedItem='integer | nil', default='integer',
        updated='pl.Map<string, integer>', loopKey='string', loopValue='integer', step='string',
        id='1 | 2', flags='pl.Map<string, boolean>', enabled='boolean | nil', inherited='boolean',
        empty='pl.Map<any, any>', blank='pl.Map<any, any>', name='string | nil', firstKey='integer',
        fromSource='pl.Map<string, boolean>', copiedKey='string', copiedValue='integer', copiedId='1 | 2',
    ), 'penlight maps')

    invalid = [
        ("local M = require 'pl.Map'", None),
        ("local d = M{count=1}", None),
        ("d:set(1, 2)", 'type-param-mismatch'),
        ("d:set('total', 'bad')", 'type-param-mismatch'),
        ("d['other'] = true", 'type-assign-mismatch'),
        ("d:setdefault('test', 'bad')", 'type-param-mismatch'),
        ("local wrongKey = d:get(2)", 'type-param-mismatch'),
        ("local bad = d:getvalues({1})", 'type-param-mismatch'),
        ("d:update({count='bad'})", 'type-param-mismatch'),
        ("d:set('x',nil)", None),
        ("d['other'] = nil", None),
        ("---@param (readonly) src pl.Map<string,integer>", None),
        ("local function read(src)", None),
        ("    local get = src:get('x')", None),
        ("    local keys = src:keys()", None),
        ("    src:set('x',1)", 'type-assign-mismatch'),
        ("    src:setdefault('y',2)", 'type-assign-mismatch'),
        ("    src:update({z=1})", 'type-assign-mismatch'),
        ("end", None),
    ]
    check_penlight_errors(open_sample, 'penlight_invalid_maps', invalid)


def check_penlight_collections(open_sample):
    lines = [
        "local L = require 'pl.List'",
        "local M = require 'pl.Map'",
        "local MM = require 'pl.MultiMap'",
        "local O = require 'pl.OrderedMap'",
        "local S = require 'pl.Set'",
        "local map = M{a=1}",
        "local multi = MM{a={1,2}, b={3,4}}",
        "local group = multi:get('a')",
        "local first = multi:values()[1][1]",
        "local fromMap = MM(map)",
        "local nested = MM(multi)",
        "local rows = MM{a={{id=1},{id=2}}}",
        "local id = rows:values()[1][1].id",
        "local emptyGroup = MM{a={}}",
        "local groups = L{1,2}:partition(function(i) return tostring(i) end)",
        "local missing = L{1}:partition(function() return nil end)",
        "local ordered = O{{a=1},{b=2}}",
        "local once = O(ordered)",
        "local copy = O(once)",
        "local nestedCopy = O(O(ordered))",
        "local nestedMulti = MM(O{a=1})",
        "local keys = copy:keys()",
        "local values = copy:values()",
        "local result = ordered:insert(1,'a'):set('c',3):sort()",
        "local updated = ordered:update({x=2})",
        "local entry = ordered:get('x')",
        "for key,value in ordered:iter() do",
        "    local loopKey = key",
        "    local loopValue = value",
        "end",
        "local direct = O{first=false}",
        "local plain = O({})",
        "local names = S{'a','b'}",
        "local again = S(names)",
        "local fromKeys = S(map)",
        "local ints = S(L{1,2})",
        "---@type integer[]",
        "local numbers",
        "local typed = S(numbers)",
        "local item = S.values(typed)[1]",
        "---@type (string | nil)[]",
        "local words",
        "local optional = S(words)",
        "---@type { id: integer }[]",
        "local records",
        "local recordSet = S(records)",
        "local blank = {}",
        "local emptyAlias = S(blank)",
        "local exists = names['a']",
        "local items = S.values(names)",
        "local lengths = S.map(names,function(s) return #s end)",
        "local all = S.union(names,ints)",
        "local plus = names + 'c'",
        "local merged = names + again",
        "local both = names * again",
        "local diff = names - 'a'",
        "local sym = names ^ again",
        "local count = #names",
        "local empty = S{}",
        "local tablex = require 'pl.tablex'",
        "local set = tablex.makeset{1,2}",
        "local env = require 'pl.import_into'()",
        "local other = env.MultiMap{a={1,2}}",
        "local original = env.OrderedMap{x=1}",
        "local flags = env.Set{true,false}",
    ]
    query, issues = open_sample('penlight_collections', lines)
    check_values(query, issues, lines, dict(
        multi='pl.MultiMap<string, integer>', group='pl.List<integer> | nil', first='integer',
        fromMap='pl.MultiMap<string, integer>', nested='pl.MultiMap<string, pl.List<integer>>',
        id='1 | 2', emptyGroup='pl.MultiMap<string, any>', groups='pl.MultiMap<string, integer>',
        missing="pl.MultiMap<'<nil>', integer>", ordered='pl.OrderedMap<string, integer>',
        nestedCopy='pl.OrderedMap<string, integer>', nestedMulti='pl.MultiMap<string, integer>',
        typed='pl.Set<integer>', item='integer', optional='pl.Set<string>',
        recordSet='pl.Set<{ id: integer }>', emptyAlias='pl.Set<any>',
        copy='pl.OrderedMap<string, integer>', keys='pl.List<string>', values='pl.List<integer>',
        result='pl.OrderedMap<string, integer>', updated='pl.OrderedMap<string, integer> | nil',
        entry='integer | nil', loopKey='string', loopValue='integer',
        direct='pl.OrderedMap<string, boolean>', plain='pl.OrderedMap<any, any>',
        names='pl.Set<string>', again='pl.Set<string>', fromKeys='pl.Set<string>', ints='pl.Set<integer>',
        exists='true | nil', items='pl.List<string>', lengths='pl.Set<integer>', all='pl.Set<string | integer>',
        plus='pl.Set<string>', merged='pl.Set<string>', both='pl.Set<string>', diff='pl.Set<string>',
        sym='pl.Set<string>', count='integer', empty='pl.Set<any>', set='pl.Set<integer>',
        other='pl.MultiMap<string, integer>', original='pl.OrderedMap<string, integer>', flags='pl.Set<boolean>',
    ), 'penlight collections')

    invalid = [
        ("local O = require 'pl.OrderedMap'", None),
        ("local MM = require 'pl.MultiMap'", None),
        ("local S = require 'pl.Set'", None),
        ("local M = require 'pl.Map'", None),
        ("local m = MM{a={1,2}}", None),
        ("m:set(1, 3)", 'type-param-mismatch'),
        ("m:set('x','bad')", 'type-param-mismatch'),
        ("m:set('x',nil)", None),
        ("m:update(M{x=1})", None),
        ("m:update({a={1}})", None),
        ("m:update({})", None),
        ("m:update({a={false}})", 'type-param-mismatch'),
        ("m:update({a=1})", 'type-param-mismatch'),
        ("m:update({a={1},b={'bad'}})", 'type-param-mismatch'),
        ("m:update(M{x=true})", 'type-param-mismatch'),
        ("---@type pl.Map<string,boolean>", None),
        ("local wrong", None),
        ("m:update(wrong)", 'type-param-mismatch'),
        ("---@type pl.Map<string,integer>", None),
        ("local good", None),
        ("m:update(good)", None),
        ("local o = O{{a=1},{b=2}}", None),
        ("o:set('x',3)", None),
        ("o:set('a',nil)", None),
        ("o:set('x',false)", 'type-param-mismatch'),
        ("o:insert(1,3,1)", 'type-param-mismatch'),
        ("o:insert(1,'x')", None),
        ("o:insert(1,'x',false)", 'type-param-mismatch'),
        ("o:update({{a=3},{b=4}})", None),
        ("o:update({})", None),
        ("o:update({x=3})", None),
        ("o:update(o)", None),
        ("o:update(good)", None),
        ("o:update(M{x=1})", None),
        ("o:update({x='bad'})", 'type-param-mismatch'),
        ("o:update({{x=false}})", 'type-param-mismatch'),
        ("o:update({{x=1},{y=false}})", 'type-param-mismatch'),
        ("o:update({1})", 'type-param-mismatch'),
        ("o:update(O{x=false})", 'type-param-mismatch'),
        ("---@type pl.OrderedMap<string,boolean>", None),
        ("local bad", None),
        ("o:update(bad)", 'type-param-mismatch'),
        ("local numeric = O{[3]='v'}", None),
        ("numeric:update({[3]='ok'})", None),
        ("numeric:update({{[3]='ok'}})", None),
        ("numeric:update({[3]=true})", 'type-param-mismatch'),
        ("numeric:update({{[3]=false}})", 'type-param-mismatch'),
        ("o:sort(function(a,b) return a<b end)", None),
        ("local s = S{'x'}", None),
        ("s['x'] = false", 'type-assign-mismatch'),
        ("s['x'] = nil", None),
        ("s['a'] = true", None),
        ("---@param (readonly) a pl.MultiMap<string,integer>", None),
        ("---@param (readonly) b pl.OrderedMap<string,integer>", None),
        ("local function test(a,b)", None),
        ("    a:set('x',1)", 'type-assign-mismatch'),
        ("    a:update({foo={1}})", 'type-assign-mismatch'),
        ("    b:set('x',1)", 'type-assign-mismatch'),
        ("    b:insert(1,'x',1)", 'type-assign-mismatch'),
        ("    b:sort()", 'type-assign-mismatch'),
        ("    b:update({a=2})", 'type-assign-mismatch'),
        ("end", None),
    ]
    check_penlight_errors(open_sample, 'penlight_invalid_collections', invalid)


def check_bulk_arrays(open_sample, name):
    lines = ["local tablex = require 'pl.tablex'"] if name == 'penlight' else []
    lines.append("local src = { 'red', 'blue' }")
    copied = "'red' | 'blue'"
    expected = {}

    def copy(key, path, args):
        lines.extend([
            f'local {key} = {{}}',
            f'local {key}Result = {path}({key}, {args})',
            f'local {key}Item = {key}[1]',
            f'local {key}Output = {key}Result[1]',
        ])
        expected[key + 'Item'] = copied
        expected[key + 'Output'] = copied

    if name == 'penlight':
        append = 'tablex.insertvalues'
        copy('positioned', append, '1, src')
        copy('copied', 'tablex.icopy', 'src')
        copy('moved', 'tablex.move', 'src, 1, 1, 2')
        lines.extend([
            "local numbers = {}",
            "tablex.set(numbers, function(i) return i end, 1, 2)",
            "local generated = numbers[1]",
            "local flags = {}",
            "tablex.set(flags, false, 1, 2)",
            "local flag = flags[1]",
            "local changed = { 1 }",
            "tablex.set(changed, function(i) return 'x' end, 1, 1)",
            "local replacement = changed[1]",
        ])
        expected.update(generated='integer', flag='false', replacement="integer | 'x'")
        _, invalid = open_sample('invalid_position', ["local tablex = require 'pl.tablex'",
                                                    "tablex.insertvalues({}, false, { 1 })"])
        errors = [(item['range']['start']['line'], item['code']) for item in invalid
                  if item.get('severity', 1) <= 2 and not item.get('tags')]
        if errors != [(1, 'type-param-mismatch')]:
            raise ValueError(f'{name} invalid insertion position: {errors}')
    elif name == 'tex-lualibs':
        append = 'table.append'
        copy('prepended', 'table.prepend', 'src')
    else:
        append = 'table.Add'
        lines.extend(["local keys = {}", "table.Add(keys, {key = 'value'})", "local keyed = keys[1]"])
        expected['keyed'] = "'value'"

    def empty_source(key, path, args='{}'):
        lines.extend([
            f'local {key} = {{ 1 }}',
            f'local {key}Result = {path}({key}, {args})',
            f'local {key}First = {key}[1]',
            f'local {key}Returned = {key}Result[1]',
        ])
        expected[key + 'First'] = '1'
        expected[key + 'Returned'] = '1'

    empty_source('unchanged', append)
    if name == 'penlight':
        empty_source('positionedEmpty', append, '1, {}')
        empty_source('movedEmpty', 'tablex.move')
        lines.extend(["local tail = { 1 }", "tablex.icopy(tail, {})", "local cleared = tail[1]"])
        expected['cleared'] = 'integer | nil'
    elif name == 'tex-lualibs':
        empty_source('prependedEmpty', 'table.prepend')

    copy('appended', append, 'src')
    lines.extend([
        "local original = src[1]",
        "local mixed = { 1 }",
        f"local merged = {append}(mixed, src)",
        "local mixedItem = mixed[1]",
        "local mixedOutput = merged[2]",
        f"local alias = {append}",
        "local records = {}",
        "local result = alias(records, {{ name = 'ok' }})",
        "local field = records[1].name",
        "local resultField = result[1].name",
        "local empty = {}",
        f"local stillEmpty = {append}(empty, {{}})",
        "local absent = empty[1]",
        "local alsoAbsent = stillEmpty[1]",
    ])
    expected.update(original="'red'", mixedItem='integer | ' + copied, mixedOutput='1 | ' + copied,
                    field="'ok'", resultField="'ok'", absent='nil', alsoAbsent='nil')
    query, issues = open_sample('bulk_arrays', lines)
    check_values(query, issues, lines, expected, name + ' bulk arrays')


def check_tables(client, folder, name):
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

    if name == 'penlight':
        check_penlight_arrays(open_sample)
        check_penlight_lists(open_sample)
        check_penlight_maps(open_sample)
        check_penlight_collections(open_sample)
    if name in ('penlight', 'tex-lualibs', 'garrysmod'):
        check_bulk_arrays(open_sample, name)
    if name not in STDLIB:
        return
    groups = STDLIB[name]
    paths = sorted({path for group in groups.values() for path in group})

    query, _ = open_sample('stdlib_paths', [path + '(...)' for path in paths])
    failures = []
    for line, path in enumerate(paths):
        column = len(path) - 1
        if not query('signatureHelp', line, column + 2).get('signatures'):
            failures.append((path, 'signature'))
        if not query('definition', line, column):
            failures.append((path, 'definition'))
        if not query('hover', line, column).get('contents'):
            failures.append((path, 'hover'))
    if failures:
        raise ValueError(f'{name} standard library lookup failures: {failures}')

    lines = [
        "local source = { tag = 'ok' }",
        "local existing = rawget(source, 'tag')",
        "local t = {}",
        "local set = rawset",
        "set(t, 'tag', 'written')",
        "local direct = t.tag",
        "local fetched = rawget(t, 'tag')",
    ]
    expected = {'existing': "'ok'", 'direct': "'written'", 'fetched': "'written'"}
    if name in ('pico8', 'picotron'):
        lines += [
            "local cursor = print('x', 1)",
            "local positioned = print('x', 3, 4, 5)",
            "local length = rawlen({})",
            "local equal = rawequal(t, source)",
            "local meta = getmetatable(t)",
            "local entries = {}",
            "local appended = add(entries, 'one')",
            "local firstEntry = entries[1]",
            "local insert = add",
            "local other = {}",
            "insert(other, 'two', 1)",
            "local positionedEntry = other[1]",
            "local total = count(entries)",
            "local matches = count(entries, 'one')",
            "local nextEntry = all(entries)()",
            "for entry in all(entries) do",
            "    local loopItem = entry",
            "end",
            "local records = {}",
            "add(records, { name = 'ok' })",
            "foreach(records, function(record)",
            "    local entryName = record.name",
            "end)",
            "local numeric = rnd(3)",
            "local unit = rnd()",
            "local pickedItem = rnd(entries)",
            "local removedValue = del(entries, 'none')",
            "local removedIndex = deli(other, 1)",
            "local removedLast = deli(other)",
            "local varied = {}",
            "add(varied, 'one')",
            "add(varied, 2)",
            "local variedItem = varied[1]",
        ]
        expected.update(cursor='number', positioned='number', length='integer',
                        equal='boolean', meta='table | nil')
        expected.update(firstEntry='string', positionedEntry='string', total='number', matches='number',
                        nextEntry='string | nil', loopItem='string', entryName='string',
                        numeric='number', unit='number', pickedItem='string | nil',
                        removedValue='string | nil', removedIndex='string | nil', removedLast='string | nil',
                        variedItem='string | integer')
        if name == 'pico8':
            expected['appended'] = "'one'"
        invalid = ["add({}, 'bad', false)", "rnd(false)"]
        _, diagnostics = open_sample('array_arguments', invalid)
        errors = sorted((item['range']['start']['line'], item['code']) for item in diagnostics
                        if item.get('severity', 1) <= 2 and not item.get('tags'))
        if errors != [(0, 'type-param-mismatch'), (1, 'type-param-mismatch')]:
            raise ValueError(f'{name} array argument diagnostics: {errors}')
    else:
        lines += [
            "local proxy = setmetatable({}, { __index = { field = 23 } })",
            "local inherited = proxy.field",
            "local absent = rawget(proxy, 'field')",
            "local captured = string.match('z', '()z')",
            "local replaced = string.gsub('z', 'z', function(s) return s end)",
            "local parsed = tonumber('37')",
            "local date = os.date('*t')",
            "local rows = {}",
            "local index = table.insert(rows, 'ok')",
            "local element = rows[1]",
            "local removed = table.remove(rows)",
            "local formatted = tostring(3)",
            "local checked = assert('ok')",
        ]
        date_type = {'garrysmod': 'DateData', 'starfallex': 'table', 'TTSLua': 'osdate'}
        expected.update(inherited='23', absent='nil', captured='integer | nil', replaced='string',
                        parsed='37', date=date_type[name], index='nil' if name == 'TTSLua' else 'number',
                        element='string', removed='string', formatted='string', checked="'ok'")
    if name != 'picotron':
        lines += [
            "local picked = select(2, true, 'picked', 33)",
            "local unpacked = unpack({11, 'y'})",
        ]
        expected.update(picked="'picked'", unpacked='11')
    if name == 'garrysmod':
        lines += [
            "local fromGlobal = _G.rawget(source, 'tag')",
            "local detail = debug.getinfo(1, '>S', function() end)",
            "local clamped = math.Clamp(5, 1, 8)",
            "local trimmed = string.Trim(' hi ')",
            "local vector = Vector(1, 2, 3)",
            "local character = utf8.char(65)",
        ]
        expected.update(fromGlobal="'ok'", detail='DebugInfo', clamped='number',
                        trimmed='string', vector='Vector', character='string')
    if name == 'starfallex':
        lines += [
            "local position = table.insert(rows, 1, 'first')",
            "local status = xpcall(function() return 'ok' end, function(err, trace) return trace end)",
        ]
        expected.update(position='number', status='true | false')
    query, issues = open_sample('stdlib_types', lines)
    check_values(query, issues, lines, expected, name + ' standard library')


def check_gmod_insert(client, folder):
    text = """local list = {}
local first = table.insert(list, 'last')
local second = table.insert(list, 1, 'first')
local value = list[1]
"""
    file = folder / 'insert.lua'
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })
    issues = client.request('textDocument/diagnostic', textDocument=document)['items']
    errors = [item.get('code') for item in issues if item.get('severity', 1) <= 2 and not item.get('tags')]
    if errors:
        raise ValueError(f'Unexpected table.insert diagnostics: {errors}')
    for line, expected in enumerate(('first: number', 'second: number', 'value: string'), 1):
        hover = client.request('textDocument/hover', textDocument=document,
                               position={'line': line, 'character': len('local ')}) or {}
        if f'local {expected}\n' not in hover.get('contents', {}).get('value', ''):
            raise ValueError(f'Expected {expected} from Garry\'s Mod table.insert, got {hover}')


def check_lualogging(client, folder):
    appenders = ('console', 'email', 'file', 'nginx', 'rolling_file', 'rsyslog', 'socket', 'sql')
    lines = ["local logging = require 'logging'"]
    calls = []
    for name in appenders:
        options = 'table' if name == 'nginx' else f'logging.{name}.options'
        lines.extend(['do', f"local mod = require 'logging.{name}'", f'---@type {options}', 'local opts'])
        for i, constructor in enumerate(('mod', 'mod.new', f'logging.{name}')):
            variable = f'logger{i}'
            calls.append((name, constructor, variable, len(lines)))
            lines.extend([f'local {variable} = {constructor}(opts)', f"{variable}:info('ok')"])
        lines.append('end')

    file = folder / 'appenders.lua'
    text = '\n'.join(lines) + '\n'
    file.write_bytes(text.encode())
    document = {'uri': file.as_uri()}
    client.send(method='textDocument/didOpen', params={
        'textDocument': dict(document, languageId='lua', text=text, version=1),
    })

    def query(method, line, column):
        return client.request('textDocument/' + method, textDocument=document,
                              position={'line': line, 'character': column}) or {}

    def completions(line, column):
        choices = query('completion', line, column)
        items = choices.get('items', []) if isinstance(choices, dict) else choices
        return {item['label'].split('(')[0] for item in items}

    issues = client.request('textDocument/diagnostic', textDocument=document)['items']
    errors = [(item['range']['start']['line'], item.get('code')) for item in issues
              if item.get('severity', 1) <= 2 and not item.get('tags')]
    field_line = next(line for _, ctor, _, line in calls if ctor.startswith('logging.'))
    missing = set(appenders) - completions(field_line, lines[field_line].index('logging.') + len('logging.'))
    if missing:
        raise ValueError(f'Missing LuaLogging appenders: {sorted(missing)}')
    failed = []
    for name, constructor, variable, line in calls:
        hover = query('hover', line, len('local ')).get('contents', {}).get('value', '')
        signature = query('signatureHelp', line, lines[line].index('(') + 1)
        info = query('signatureHelp', line + 1, lines[line + 1].index('(') + 1)
        if (f'local {variable}: logging.logger\n' not in hover
                or not signature.get('signatures') or not info.get('signatures')
                or 'info' not in completions(line + 1, len(variable) + 1)):
            failed.append((name, constructor))
    if errors or failed:
        raise ValueError(f'LuaLogging constructor failures: {failed}, diagnostics: {errors}')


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
    if library.parent.name in ('nodemcu-esp32', 'nodemcu-esp8266'):
        check_nodemcu(client, folder, library)
        check_displays(client, folder, library)
    if library.parent.name in STDLIB or library.parent.name in ('penlight', 'tex-lualibs'):
        check_tables(client, folder, library.parent.name)
    if library.parent.name == 'garrysmod':
        check_gmod_insert(client, folder)
    if library.parent.name == 'lualogging':
        check_lualogging(client, folder)
    if library.parent.name == 'penlight':
        check_penlight(client, folder)
    if library.parent.name == 'fivem':
        check_fivem(client, folder)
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
    config.update({k: v for k, v in settings.items() if k.startswith('[') and k.endswith(']')})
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
