---@meta

Citizen = {}

---@param milliseconds number
function Citizen.Wait(milliseconds) end

---@param milliseconds number
---@param handler fun()
---@return integer
function Citizen.SetTimeout(milliseconds, handler) end

---@param handle integer
---@return boolean
function Citizen.ClearTimeout(handle) end

---@param handler fun()
---@return integer
function Citizen.CreateThread(handler) end

---@param handler fun()
---@param name? string
---@return boolean
function Citizen.CreateThreadNow(handler, name) end

---@param message string
function Citizen.Trace(message) end

---@param hash Hash
---@param ... any
---@return any ...
function Citizen.InvokeNative(hash, ...) end

---@param awaitable FiveM.Promise
---@return any
function Citizen.Await(awaitable) end

---@return userdata
function Citizen.PointerValueInt() end

---@return userdata
function Citizen.PointerValueFloat() end

---@return userdata
function Citizen.PointerValueVector() end

---@param value number
---@return userdata
function Citizen.PointerValueIntInitialized(value) end

---@param value number
---@return userdata
function Citizen.PointerValueFloatInitialized(value) end

---@return userdata
function Citizen.ReturnResultAnyway() end

---@return userdata
function Citizen.ResultAsInteger() end

---@return userdata
function Citizen.ResultAsLong() end

---@return userdata
function Citizen.ResultAsFloat() end

---@return userdata
function Citizen.ResultAsString() end

---@return userdata
function Citizen.ResultAsVector() end

function Citizen.ResultAsObject() end

---@param callback function
---@return userdata
function Citizen.ResultAsObject2(callback) end

---@param callback function
---@return string?
function Citizen.GetFunctionReference(callback) end

---@param milliseconds number
function Wait(milliseconds) end

---@param milliseconds number
---@param handler fun()
---@return integer
function SetTimeout(milliseconds, handler) end

---@param handle integer
---@return boolean
function ClearTimeout(handle) end

---@param handler fun()
---@return integer
function CreateThread(handler) end

promise = {}

---@param initializer? (fun(deferred:FiveM.Promise))|table
---@return FiveM.Promise
function promise.new(initializer) end

---@class FiveM.Promise
---@field state number
---@field value any
local Promise = {}

---@param value? any
---@return FiveM.Promise
function Promise:resolve(value) end

---@param reason? any
---@return FiveM.Promise
function Promise:reject(reason) end

---@param onSuccess? function
---@param onFailure? function
---@return FiveM.Promise
function Promise:next(onSuccess, onFailure) end

---@param value string|number|boolean
---@param caseSensitive? boolean
---@return Hash
function joaat(value, caseSensitive) end

---@param handler function
---@return table
function defer(handler) end
