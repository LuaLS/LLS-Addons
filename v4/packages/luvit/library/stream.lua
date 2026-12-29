---@meta

---@class luvit.stream.Stream: luvit.core.Emitter
local Stream = {}

---@param options? table
---@return luvit.stream.Stream
function Stream:new(options) end

---@generic T
---@param destination T
---@param options? table
---@return T
function Stream:pipe(destination, options) end

---@class luvit.stream.Readable: luvit.stream.Stream
---@field readable boolean
local Readable = {}

---@param options? table
---@return luvit.stream.Readable
function Readable:new(options) end

---@param chunk? any
---@return boolean
function Readable:push(chunk) end

---@param chunk any
---@return boolean
function Readable:unshift(chunk) end

---@param size? integer
---@return any
function Readable:read(size) end

---@param size integer
function Readable:_read(size) end

---@param destination? luvit.stream.Stream
---@return self
function Readable:unpipe(destination) end

---@return self
function Readable:pause() end

---@return self
function Readable:resume() end

---@param event string
---@param callback function
---@return self
function Readable:addListener(event, callback) end

---@param stream luvit.stream.Stream
---@return self
function Readable:wrap(stream) end

---@class luvit.stream.Writable: luvit.stream.Stream
---@field writable boolean
local Writable = {}

---@param options? table
---@return luvit.stream.Writable
function Writable:new(options) end

---@param chunk any
---@param callback? function
---@return boolean
function Writable:write(chunk, callback) end

function Writable:cork() end

function Writable:uncork() end

---@overload fun(callback: function)
---@param chunk? any
---@param callback? function
function Writable:_end(chunk, callback) end

---@param chunk any
---@param callback function
function Writable:_write(chunk, callback) end

---@class luvit.stream.Duplex: luvit.stream.Readable
---@field writable boolean
local Duplex = {}

---@param options? table
---@return luvit.stream.Duplex
function Duplex:new(options) end

---@param chunk any
---@param callback? function
---@return boolean
function Duplex:write(chunk, callback) end

function Duplex:cork() end

function Duplex:uncork() end

---@overload fun(callback: function)
---@param chunk? any
---@param callback? function
function Duplex:_end(chunk, callback) end

---@param chunk any
---@param callback function
function Duplex:_write(chunk, callback) end

---@class luvit.stream.Transform: luvit.stream.Duplex
local Transform = {}

---@param options? table
---@return luvit.stream.Transform
function Transform:new(options) end

---@param chunk any
---@param callback function
function Transform:_transform(chunk, callback) end

---@class luvit.stream.PassThrough: luvit.stream.Transform
local PassThrough = {}

---@param options? table
---@return luvit.stream.PassThrough
function PassThrough:new(options) end

---@class luvit.stream.Observable: luvit.stream.Transform
local Observable = {}

---@param options? table
---@return luvit.stream.Observable
function Observable:new(options) end

---@return luvit.stream.Readable
function Observable:observe() end

return {
    Stream = Stream,
    Readable = Readable,
    Writable = Writable,
    Duplex = Duplex,
    Transform = Transform,
    PassThrough = PassThrough,
    Observable = Observable,
}
