"""Exercise host-specific environments, syntax and library overrides."""


ENTRY_POINTS = {
    'darkrp': """hook.Add('playerGetSalary', 'audit', function(ply, amount)
    if ply:isArrested() then
        return true, 'Paused', 0
    end
    DarkRP.notify(ply, 0, 5, DarkRP.formatMoney(amount))
end)
DarkRP.createEntity('Kiosk', {
    ent = 'example_kiosk', model = 'models/props_c17/consolebox01a.mdl',
    price = 100, max = 2, cmd = 'buykiosk', allowed = { TEAM_CITIZEN },
})
hook.Add('PlayerSpawn', 'welcome', function(ply)
    ply:addMoney(20)
end)""",
    'starfallex': """local origin = chip():getPos()
if SERVER then
    timer.create('heartbeat', 1, 0, function()
        net.start('position')
        net.writeVector(origin)
        net.send(owner())
    end)
else
    net.receive('position', function(len, sender)
        origin = net.readVector()
    end)
    hook.add('render', 'screen', function()
        render.setColor(Color(20, 80, 160))
        render.drawRect(0, 0, 64, 64)
    end)
end""",
    'lovr': """local position = vector(0, 1, -2)
function lovr.conf(t)
    local bootConfig = t
    local defaultGlobals = t.math.globals
    t.identity = 'example'
    t.modules.task = false
    t.headset.overlay = 2
    t.headset.supersample = true
    t.headset.extensions = { 'XR_EXT_hand_tracking' }
    local windowWidth = t.window.width
    t.window.title = 'Example'
end
function lovr.update(dt)
    local frameTime = dt
    position = position + vector(0, dt, 0)
end
function lovr.draw(pass)
    local framePass = pass
    local frameWidth = pass:getWidth()
    pass:setColor(0.2, 0.5, 1, 1)
    pass:box(position, vector(.5), quaternion())
    pass:text('Hello', 0, 1.8, -2, .2)
end
lovr.mousepressed = function(x, y, button)
    local mouseButton = button
end
function lovr.filechanged(path, action, oldpath)
    local previous = oldpath
end
function lovr.quit(code)
    local statusCode = code
end
local versionMajor = lovr.getVersion()""",
    'luanti': """local mod = core.get_current_modname()
if not mod then return end
local translate = core.get_translator(mod)
core.register_node(mod .. ':signal', {
    description = translate('Signal'),
    tiles = { 'signal.png' },
    on_construct = function(pos)
        core.get_node_timer(pos):start(3)
    end,
    on_timer = function(pos)
        core.get_meta(pos):set_int('ready', 1)
        return false
    end,
})
minetest.register_chatcommand('signal', {
    func = function(name, param)
        local player = minetest.get_player_by_name(name)
        if not player then return false, 'Offline' end
        local stack = ItemStack(mod .. ':signal')
        player:get_inventory():add_item('main', stack)
        return true, translate('Ready')
    end,
})""",
    'pico8': """local x = 0
function _init()
    cartdata('example')
    x = dget(0)
end
function _update60()
    if btn(1) then
        x += 1
        dset(0, x)
    end
end
function _draw()
    cls(0)
    spr(1, x, 24)
    print('score', 5, 5, 7)
end""",
    'xmake': """set_project('demo')
add_rules('mode.debug', 'mode.release')
target('tool')
    set_kind('binary')
    add_files('src/*.cpp')
    on_build(function(t)
        local out = t:targetdir()
        local files = t:sourcefiles()
    end)
target_end()""",
    'cc-tweaked': """local handle = fs.open('config', 'r')
if handle then
    local line = handle.readLine()
    handle.close()
end
function paint()
    local m = peripheral.find('monitor')
    if not m then return end
    m.setCursorPos(1, 1)
    m.write('Hello')
end
local ev, code = os.pullEvent('key')
if code == keys.enter then paint() end""",
    'luvit': """local http = require('http')
local server = http.createServer(function(req, res)
    res:writeHead(200, {['Content-Type']='text/plain'})
    res:finish('ok')
end)
server:listen(8080)""",
    'luasql': """local sql = require 'luasql.sqlite3'
local env = sql.sqlite3()
local db = assert(env:connect(':memory:'))
local rows = assert(db:execute('select 1 as id'))
if type(rows) ~= 'number' then
    local row = rows:fetch({}, 'a')
    rows:close()
end
db:close()
env:close()""",
    'rapidjson': """local json = require 'rapidjson'
local doc = json.Document()
local ok, message = doc:parse('{"item":3}')
if not ok then print(message) end
local output = doc:stringify({ pretty = true })""",
    'lua-enet': """local enet = require 'enet'
local host = assert(enet.host_create())
local event = host:service(1)
if event and event.type == 'receive' then
    print(event.data, event.channel)
end
host:destroy()""",
    'love2d': """function love.conf(t)
    t.window.title = "Example"
    t.modules.physics = true
end
function love.load()
    love.window.setTitle("Sample")
end
function love.update(dt)
    local distance = dt * 10
end
function love.draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Hello", 50, 35)
end
function love.keypressed(key)
    if key == "escape" then love.event.quit() end
end""",
    'garrysmod': """function ENT:Initialize()
    self:SetModel("example")
    self:PhysicsInit(SOLID_VPHYSICS)
end
function SWEP:PrimaryAttack()
    local owner = self:GetOwner()
    if IsValid(owner) then owner:GetPos() end
end
hook.Add("HUDPaint", "Example", function()
    local me = LocalPlayer()
    if not IsValid(me) then return end
    draw.SimpleText(me:Nick(), "Default", 5, 5, color_white)
end)""",
    'fivem': """RegisterCommand("status", function(src, args, raw)
    local value = args[1]
    TriggerClientEvent("example", src, value, raw)
end, false)
CreateThread(function()
    local me = PlayerPedId()
    local distance = #(GetEntityCoords(me) - vector3(0, 0, 0))
    Wait(0)
end)
exports("example", function() return true end)
AddEventHandler("status", function()
    LocalPlayer.state:set("ok", true, true)
end)""",
}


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
