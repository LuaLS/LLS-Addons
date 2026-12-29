---@meta luassert.stub

---@class(local) Behavior
---@field returns fun(...: any): luassert.stub.instance
---@field invokes fun(callback: function|table): luassert.stub.instance

---@class luassert.stub.instance: luassert.spy, Behavior
---@overload fun(...: any): (...any)
---@field by_default Behavior
---@field on_call_with fun(...: any): Behavior
---@field clear fun(self: luassert.stub.instance): luassert.stub.instance

---@overload fun(): luassert.stub.instance
---@param target table?
---@param key any
---@param ... any
---@return luassert.stub.instance
local function create(target, key, ...) end

---@class(local) Stubs
---@overload $create
---@field new $create
local stubs = {}

return stubs
