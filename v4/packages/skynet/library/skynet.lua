---@meta skynet

---@import 'skynet.codecache' { Cache }

---@alias(local) Address integer|string
---@alias(local) ProtocolKey integer|string
---@alias(local) Buffer string|userdata
---@alias(local) SendResult integer|false|nil
---@alias(local) Packer fun(...: any): (Buffer, integer?)
---@alias(local) Dispatch fun(session: integer, source: integer, ...: any)
---@alias(local) UnknownRequest fun(session: integer, address: integer, msg: userdata, sz: integer, prototype: ProtocolKey)
---@alias(local) UnknownResponse fun(session: integer, address: integer, msg: userdata, sz: integer)
---@alias(local) Reply fun(ok: boolean|'TEST', ...: any): boolean?

---@class(local) Protocol
---@field name string
---@field id integer
---@field pack? Packer
---@field unpack? fun(msg: userdata, sz: integer): (...any)
---@field dispatch? Dispatch
---@field trace? boolean

---@alias(local) Request { [integer]: any, n?: integer }
---@alias(local) Results { [integer]: any, n: integer }
---@alias(local) Iterator fun(): (Request?, Results|false|nil)

---@class(local) Batch
---@overload fun(obj: Request): Batch
---@field timeout? boolean
---@field add fun(self: Batch, obj: Request): Batch
---@field close fun(self: Batch)
---@field select fun(self: Batch, timeout?: integer): (Iterator, nil, nil, Batch)

---@overload fun(name: string, ...: any): integer
---@overload fun(global: true, name: string, ...: any): integer
local function locate(global, ...) end

---@overload fun(): integer
---@overload fun(ret: 'init'): string?
---@overload fun(ret: table)
---@overload fun(ret: integer): string
---@overload fun(ret: thread): integer?
local function task(ret) end

---@overload fun(addr: Address, typename: ProtocolKey, msg: string, size?: integer): SendResult
---@param addr Address
---@param typename ProtocolKey
---@param msg userdata
---@param size integer
---@return SendResult
local function rawsend(addr, typename, msg, size) end

---@overload fun(dest: Address, source: integer, typename: ProtocolKey, session: integer?, msg: string, size?: integer): SendResult
---@param dest Address
---@param source integer
---@param typename ProtocolKey
---@param session integer?
---@param msg userdata
---@param size integer
---@return SendResult
local function redirect(dest, source, typename, session, msg, size) end

---@overload fun(addr: Address, typename: ProtocolKey, msg: string, size?: integer): (userdata, integer)
---@param addr Address
---@param typename ProtocolKey
---@param msg userdata
---@param size integer
---@return userdata, integer
local function rawcall(addr, typename, msg, size) end

---@overload fun(tag: string, addr: Address, typename: ProtocolKey, msg: string, size?: integer): (userdata, integer)
---@param tag string
---@param addr Address
---@param typename ProtocolKey
---@param msg userdata
---@param size integer
---@return userdata, integer
local function tracecall(tag, addr, typename, msg, size) end

---@overload fun(msg?: string, size?: integer): boolean
---@param msg userdata
---@param size integer
---@return boolean
local function ret(msg, size) end

---@overload fun(msg: string, size?: integer): (...any)
---@param msg userdata
---@param size integer
---@return ...any
local function unpack(msg, size) end

---@overload fun(msg: string, size?: integer)
---@param msg userdata
---@param size integer
local function trash(msg, size) end

---@overload fun(tag: string, message: string, co: thread, level?: integer)
---@param tag string
---@param message string
---@param level? integer
local function logTrace(tag, message, level) end

---@class(local) Skynet
---@field cache Cache
---@field _proto table<ProtocolKey, Protocol>
---@field PTYPE_TEXT 0
---@field PTYPE_RESPONSE 1
---@field PTYPE_MULTICAST 2
---@field PTYPE_CLIENT 3
---@field PTYPE_SYSTEM 4
---@field PTYPE_HARBOR 5
---@field PTYPE_SOCKET 6
---@field PTYPE_ERROR 7
---@field PTYPE_QUEUE 8
---@field PTYPE_DEBUG 9
---@field PTYPE_LUA 10
---@field PTYPE_SNAX 11
---@field PTYPE_TRACE 12
---@field start fun(start_func: fun())
---@field init fun(f: fun())
---@field init_service fun(start: fun())
---@field exit fun(): never
---@field self fun(): integer
---@field localname fun(name: string): integer?
---@field address fun(addr: Address): string
---@field harbor fun(addr: integer): (integer, boolean)
---@field newservice fun(name: string, ...: string|number): integer?
---@field uniqueservice $locate
---@field queryservice $locate
---@field getenv fun(key: string): string?
---@field setenv fun(key: string, value: string|number)
---@field now fun(): integer
---@field time fun(): number
---@field starttime fun(): integer
---@field hpc fun(): integer
---@field timeout fun(ti: integer, func: fun()): thread
---@field sleep fun(ti: integer, token?: any): 'BREAK'|nil
---@field yield fun(): 'BREAK'|nil
---@field wait fun(token?: any)
---@field wakeup fun(token: any): true|nil
---@field fork fun<...P>(func: fun(...P), ...P): thread
---@field killthread fun(thread: thread|string): thread?
---@field register_protocol fun(class: Protocol)
---@field dispatch fun(typename: ProtocolKey, func?: Dispatch): Dispatch?
---@field dispatch_unknown_request fun(unknown: UnknownRequest): UnknownRequest
---@field dispatch_unknown_response fun(unknown: UnknownResponse): UnknownResponse
---@field dispatch_message fun(prototype: integer, msg: userdata, sz: integer, session: integer, source: integer)
---@field send fun(addr: Address, typename: ProtocolKey, ...: any): SendResult
---@field rawsend $rawsend
---@field redirect $redirect
---@field call fun(addr: Address, typename: ProtocolKey, ...: any): (...any)
---@field rawcall $rawcall
---@field tracecall $tracecall
---@field request fun(obj?: Request): Batch
---@field genid fun(): integer
---@field context fun(): (integer?, integer?)
---@field ret $ret
---@field retpack fun(...: any): boolean
---@field ignoreret fun()
---@field response fun(pack?: Packer): Reply
---@field pack fun(...: any): (userdata, integer)
---@field packstring fun(...: any): string
---@field unpack $unpack
---@field tostring fun(msg: userdata, sz: integer): string
---@field trash $trash
---@field pcall $pcall
---@field error fun(...: any)
---@field trace fun(info?: string)
---@field tracetag fun(): string|false|nil
---@field tracelog $logTrace
---@field traceproto fun(prototype: ProtocolKey, flag?: boolean)
---@field trace_timeout fun(on: boolean)
---@field info_func fun(func: function)
---@field endless fun(): boolean
---@field mqlen fun(): integer
---@field stat fun(what: string): number?
---@field task $task
---@field uniqtask fun(): table<string, string>
---@field term fun(service: integer)
---@field memlimit fun(bytes: integer)
---@field launch fun(service: string, ...: string|number): integer?
---@field kill fun(name: Address)
---@field abort fun()
---@field register fun(name: string)
---@field name fun(name: string, handle: integer)
---@field forward_type fun(map: table<integer, integer>, start_func: fun())
---@field filter fun(f: function, start_func: fun())
---@field monitor fun(service: string, query?: boolean): integer
local skynet = {}

return skynet
