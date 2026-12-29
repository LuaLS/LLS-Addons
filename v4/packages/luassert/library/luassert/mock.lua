---@meta luassert.mock

---@overload fun(target: function, useStub: true, replacement?: function): luassert.stub.instance
---@overload fun(target: function, useStub?: false): luassert.spy
---@generic T: table
---@param target T
---@param useStub? boolean
---@param replacement? function
---@return T
local function wrap(target, useStub, replacement) end

--[[@@@ alias(transparent, local) Restored<T, Callback = function|table, Original = function|table|nil>
    return T:every(function (item)
        local name = item:valueType()
        if name == 'luassert.stub.instance' then return Original end
        if name == 'luassert.spy' then return Callback end
        return item
    end)
]]

---@generic T: table
---@param target T
---@return Restored<T>
local function revert(target) end

---@class(local) Mocks
---@overload $wrap
---@field new $wrap
---@field clear fun<T: table>(target: T): T
---@field revert $revert
local mocks = {}

return mocks
