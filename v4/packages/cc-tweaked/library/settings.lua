---@meta

---@class ccTweaked.settings.Options
---@field description? string
---@field default? any
---@field type? 'number'|'string'|'boolean'|'table'

---@class ccTweaked.settings.Details: ccTweaked.settings.Options
---@field value any
---@field changed boolean

settings = {}

---@param name string
---@param options? ccTweaked.settings.Options
function settings.define(name, options) end

---@param name string
function settings.undefine(name) end

---@param name string
---@param value number|string|boolean|table
function settings.set(name, value) end

---@param name string
---@param default? any
---@return any
function settings.get(name, default) end

---@param name string
---@return ccTweaked.settings.Details
function settings.getDetails(name) end

---@param name string
function settings.unset(name) end

function settings.clear() end

---@return string[]
function settings.getNames() end

---@param path? string
---@return boolean
function settings.load(path) end

---@param path? string
---@return boolean
function settings.save(path) end
