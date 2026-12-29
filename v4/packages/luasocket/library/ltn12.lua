---@meta ltn12

---@alias ltn12.Source fun(): (string?, string?)
---@alias ltn12.Sink fun(chunk: string?, err?: string): (integer|boolean|Lua.File|nil, string?)
---@alias ltn12.Filter fun(chunk: string?): string?
---@alias ltn12.Step fun(src: ltn12.Source, snk: ltn12.Sink): (1?, string?)

---@class ltn12
---@field _VERSION string
---@field BLOCKSIZE integer
local ltn12 = {}

---@class ltn12.filter
ltn12.filter = {}

---@generic C, E
---@param low fun(context: C, chunk: string?, extra: E): (string?, C)
---@param context C
---@param extra? E
---@return ltn12.Filter
function ltn12.filter.cycle(low, context, extra) end

---@param ... ltn12.Filter
---@return ltn12.Filter
function ltn12.filter.chain(...) end

---@class ltn12.source
ltn12.source = {}

---@return ltn12.Source
function ltn12.source.empty() end

---@param err string
---@return ltn12.Source
function ltn12.source.error(err) end

---@param handle Lua.File?
---@param err? string
---@return ltn12.Source
function ltn12.source.file(handle, err) end

---@param src fun(): (string?, string|ltn12.Source|nil)
---@return ltn12.Source
function ltn12.source.simplify(src) end

---@param s string?
---@return ltn12.Source
function ltn12.source.string(s) end

---@param t string[]
---@return ltn12.Source
function ltn12.source.table(t) end

---@param src ltn12.Source
---@return fun(chunk?: string): (string?, string?)
function ltn12.source.rewind(src) end

---@param src ltn12.Source
---@param filter ltn12.Filter
---@param ... ltn12.Filter
---@return ltn12.Source
function ltn12.source.chain(src, filter, ...) end

---@param ... ltn12.Source
---@return ltn12.Source
function ltn12.source.cat(...) end

---@class ltn12.sink
ltn12.sink = {}

---@param t? string[]
---@return ltn12.Sink sink
---@return string[] chunks
function ltn12.sink.table(t) end

---@param snk fun(chunk: string?, err?: string): (integer|boolean|Lua.File|nil, string|ltn12.Sink|nil)
---@return ltn12.Sink
function ltn12.sink.simplify(snk) end

---@param handle Lua.File?
---@param err? string
---@return ltn12.Sink
function ltn12.sink.file(handle, err) end

---@return ltn12.Sink
function ltn12.sink.null() end

---@param err string
---@return ltn12.Sink
function ltn12.sink.error(err) end

---@overload fun(filter: ltn12.Filter, nextFilter: ltn12.Filter, ...: ltn12.Filter|ltn12.Sink): ltn12.Sink
---@param filter ltn12.Filter
---@param sink ltn12.Sink
---@return ltn12.Sink
function ltn12.sink.chain(filter, sink) end

---@class ltn12.pump
ltn12.pump = {}

---@param src ltn12.Source
---@param snk ltn12.Sink
---@return 1? more
---@return string? err
function ltn12.pump.step(src, snk) end

---@param src ltn12.Source
---@param snk ltn12.Sink
---@param step? ltn12.Step
---@return 1? success
---@return string? err
function ltn12.pump.all(src, snk, step) end

return ltn12
