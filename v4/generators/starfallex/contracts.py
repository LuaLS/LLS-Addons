"""StarfallEx-specific contracts supplementing the registered type tags."""

from globals_api import GLOBALS, NAMES

PARENTS = {
    'Hologram': 'Entity', 'NextBot': 'Entity', 'Npc': 'Entity', 'Player': 'Entity',
    'Vehicle': 'Entity', 'Weapon': 'Entity', 'Vector2': 'Vector',
    'Material': 'LockedMaterial', 'NavArea': 'LockedNavArea',
}

CLASSES = {
    'VMatrix': [
        '---@operator add(VMatrix): VMatrix',
        '---@operator sub(VMatrix): VMatrix',
        '---@operator mul(VMatrix): VMatrix',
        '---@operator mul(Vector): Vector',
    ],
    'Wirelink': ['---@field [string] any', '---@field [number] any'],
}
for name, fields in [('Vector', 'xyz'), ('Angle', 'pyr'), ('Color', 'rgba'),
                     ('Quaternion', 'rijk'), ('Vector2', 'xy')]:
    values = [f'---@field {field} number' for field in fields]
    values.append('---@field [integer] number')
    if name != 'Color':
        values.append('---@operator unm: ' + name)
    for op in ('add', 'sub', 'mul', 'div'):
        values.append(f'---@operator {op}({name}): {name}')
        if op in ('mul', 'div') or name == 'Quaternion':
            values.append(f'---@operator {op}(number): {name}')
    CLASSES[name] = values
CLASSES['Quaternion'] += ['---@operator pow(number): Quaternion', '---@operator pow(Quaternion): Quaternion']

BUILTIN = {
    'bit': 'arshift band bnot bor bswap bxor lshift rol ror rshift tobit tohex',
    'math': ('abs acos asin atan atan2 ceil cos cosh deg exp floor fmod frexp ldexp log log10 '
             'max min modf pow rad random sin sinh sqrt tan tanh'),
    'coroutine': 'create resume running status wrap yield',
    'string': 'byte char dump find format gmatch gsub len lower match rep reverse sub upper',
    'table': 'concat maxn remove sort',
}
BUILTIN = {owner + '.' + name for owner, fields in BUILTIN.items() for name in fields.split()}

ALIASES = {
    'Hologram.setVel': 'setLocalVelocity',
    'Hologram.setAngVel': 'setLocalAngularVelocity',
    'render.getEye': 'getEyeVector',
    'render.getOrigin': 'getEyePos',
    'render.setMaterialEffectColourModify': 'setMaterialEffectColorModify',
    'builtins.load': 'loadstring',
    'string.startWith': 'startsWith',
}

EXTRA = {
    'LockedMaterial.destroy': '',
    'builtins.getfenv': 'location?:function|number -> table?',
    'builtins.setfenv': 'location:function|number environment:table -> function?',
    'socket.bind': 'host:string port:number backlog?:number -> ...([table]|[nil,string])',
}

PARAMETERS = {
    **{'builtins.' + name: contract for name, contract in NAMES.items()},
    'builtins.xpcall': 'func:function callback:function arg1?:any ...:any',
    'builtins.rawset': 'tbl:table key:any value:any',
    'builtins.dodir': 'path:string loadpriority?:table',
    'builtins.requiredir': 'path:string loadpriority?:table',
    'builtins.try': 'func:function catch?:fun(err:any)',
    'darkrp.hasDarkRPPrivilege': 'ply:Player privilege:string',
    'http.get': 'url:string callbackSuccess:fun(body:string,length:number,headers:table,code:number) callbackFail?:fun(reason:string) headers?:table',
    'http.post': 'url:string payload:table callbackSuccess:fun(body:string,length:number,headers:table,code:number) callbackFail?:fun(reason:string) headers?:table',
    'net.receive': 'name:string func?:fun(length:number,sender:Player?)',
    'net.readStream': 'cb:fun(data:string?)',
    'table.insert': 'list:T[] pos:integer value:T',
    'timer.create': 'name:string delay:number reps:number func:fun()',
    'timer.simple': 'delay:number func:fun()',
}
for key in ('connect', 'connect4', 'connect6'):
    PARAMETERS['socket.' + key] = ('addr:string|number port:number laddr?:string|number lport?:number'
                                   + (' family?:string' if key == 'connect' else ''))

RETURNS = {
    'builtins.loadstring': '...([function]|[nil,string])',
    'Bass.getTagsMeta': 'string?',
    'builtins.class': 'table',
    'builtins.throw': 'never',
    'builtins.rawset': '',
    'convar.getMin': 'number?',
    'Entity.getChildren': 'Entity[]',
    'find.closest': 'Entity?',
    'material.load': 'LockedMaterial',
    'navmesh.getAllNavAreas': 'LockedNavArea[]',
    'navmesh.getMarkedArea': 'LockedNavArea?',
    'navmesh.getNavAreaByID': 'LockedNavArea?',
    'navmesh.getNavArea': 'LockedNavArea?',
    'navmesh.getNearestNavArea': 'LockedNavArea?',
    'Player.getEyeTrace': 'Starfall.TraceResult',
    'Player.getWeapons': 'Weapon[]',
    'team.getPlayers': 'Player[]',
    'timer.repsleft': 'number?',
    'timer.timeleft': 'number?',
    'trace.line': 'Starfall.TraceResult',
    'trace.hull': 'Starfall.TraceResult',
    'Vehicle.checkExitPoint': 'Vector?',
    'Wirelink.getWiredTo': 'Entity?',
    'Wirelink.getWiredToName': 'string?',
    'Wirelink.inputType': 'string?',
    'Wirelink.outputType': 'string?',
}
for key in ('HTTP', 'ID3', 'MP4', 'OGG', 'Vendor', 'WMA'):
    RETURNS['Bass.getTags' + key] = 'table?'
for key in ('inBox', 'inSphere', 'inCone', 'inRay', 'byClass', 'byName', 'byModel', 'inPVS', 'all', 'sortByClosest'):
    RETURNS['find.' + key] = 'Entity[]'
for key in ('allPlayers', 'playersByName'):
    RETURNS['find.' + key] = 'Player[]'
for key in ('tcp', 'tcp4', 'tcp6', 'udp', 'udp4', 'udp6', 'connect', 'connect4', 'connect6'):
    RETURNS['socket.' + key] = '...([table]|[nil,string])'

CUSTOM = {
    **{'builtins.' + name: contract for name, contract in GLOBALS.items()},
    'builtins.rawset': """---@generic K, V
---@param tbl table
---@param key K
---@param value V
---@writes tbl[K]: V""",
    'builtins.xpcall': """---@overload async[func] fun<...P, ...R>(func: async fun(...P): (...R), callback: function, ...P): (true, ...R)
---@overload async[func] fun<...P, ...H>(func: async fun(...P), callback: fun(err:any, trace:string): (...H), ...P): (false, ...H)
---@async func
---@param func async fun(...):...
---@param callback function
---@param arg1? any
---@param ... any
---@return boolean
---@return any
---@return ... any""",
    'table.insert': """---@generic T
---@overload fun(list: T[], (readonly) value: T): number
---@param list T[]
---@param pos integer
---@param (readonly) value T
---@writes list[]: T
---@return number""",
    'os.date': """---@overload fun(format:'*t'|'!*t', time?:number): table
---@param format? string
---@param time? number
---@return string""",
}
