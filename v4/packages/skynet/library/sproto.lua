---@meta sproto

---@alias(local) Key string|integer
---@alias(local) Respond fun(args?: table, ud?: any): string
---@alias(local) Send fun(name: Key, args?: table, session?: integer, ud?: any): string

---@class(local) Protocol
---@field name string
---@field tag integer
---@field request? userdata
---@field response? userdata

---@overload fun(self: Host, data: string): ('REQUEST', string, table?, Respond?, any)
---@overload fun(self: Host, data: string): ('RESPONSE', integer, table?, any)
---@overload fun(self: Host, data: userdata, size: integer): ('REQUEST', string, table?, Respond?, any)
---@overload fun(self: Host, data: userdata, size: integer): ('RESPONSE', integer, table?, any)
local function dispatch(self, data, size) end

---@class(local) Host
---@field dispatch $dispatch
---@field attach fun(self: Host, sp: Schema): Send

---@overload fun(data: string): string
---@overload fun(data: userdata, size: integer): string
local function transform(data, size) end

---@overload fun(self: Schema, name: string, data: string, target?: table): (table, integer)
---@overload fun(self: Schema, name: string, data: userdata, size: integer, target?: table): (table, integer)
local function decode(self, name, data, ...) end

---@overload fun(self: Schema, name: Key, data: string, target?: table): (table?, string)
---@overload fun(self: Schema, name: Key, data: userdata, size: integer, target?: table): (table?, string)
local function decodeRequest(self, name, data, ...) end

---@overload fun(self: Schema, name: Key, data: string, target?: table): (table?, integer?)
---@overload fun(self: Schema, name: Key, data: userdata, size: integer, target?: table): (table?, integer?)
local function decodeResponse(self, name, data, ...) end

---@overload fun(self: Schema, typename: string): table
---@overload fun(self: Schema, typename: Key, type: 'REQUEST'|'RESPONSE'): table?
local function defaults(self, typename, type) end

---@class(local) Schema: Sproto
---@field __cobj userdata

---@class(local) Sproto
---@field new fun(bin: string): Schema
---@field sharenew fun(cobj: userdata): Schema
---@field parse fun(ptext: string): Schema
---@field pack $transform
---@field unpack $transform
---@field host fun(self: Schema, packagename?: string): Host
---@field exist_type fun(self: Schema, typename: string): boolean
---@field encode fun(self: Schema, typename: string, tbl: table): string
---@field decode $decode
---@field pencode fun(self: Schema, typename: string, tbl: table): string
---@field pdecode fun(self: Schema, typename: string, data: string|userdata, size?: integer): (table, integer)
---@field queryproto fun(self: Schema, pname: Key): Protocol
---@field exist_proto fun(self: Schema, pname: Key): boolean
---@field request_encode fun(self: Schema, protoname: Key, tbl?: table): (string, integer)
---@field response_encode fun(self: Schema, protoname: Key, tbl?: table): string
---@field request_decode $decodeRequest
---@field response_decode $decodeResponse
---@field default $defaults
local sproto = {}

return sproto
