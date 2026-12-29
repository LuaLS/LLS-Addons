---@meta

---@param filename string
---@param breadcrumb? string
---@param parameters? string
function load(filename, breadcrumb, parameters) end

---@param filename string
function save(filename) end

---@param directory? string
---@return string[]
function ls(directory) end

---@param parameters? string
function run(parameters) end

---@param message? string
function stop(message) end

function reset() end

function info() end

function flip() end

---@param text any
---@param filename? string
---@param overwrite? boolean
---@param desktop? boolean
function printh(text, filename, overwrite, desktop) end

---@return number
function time() end

---@return number
function t() end

---@overload fun(id: 0|1|7|16|17|18|19|20|21|22|23|24|25|26|46|47|48|49|50|51|52|53|54|55|56|80|81|82|83|84|85|90|91|92|93|94|95, offset?: number): number
---@overload fun(id: 4|6): string
---@overload fun(id: 30|57|110): boolean
---@overload fun(id: 100): string?
---@overload fun(id: 31): string
---@overload fun(id: 32|33|34|35|36|38|39): number
---@param id number
---@param offset? number
---@return any
function stat(id, offset) end

---@param command string
---@param arg1? any
---@param arg2? any
function extcmd(command, arg1, arg2) end

---@overload fun(): number
---@param button number
---@param player? number
---@return boolean
function btn(button, player) end

---@overload fun(): number
---@param button number
---@param player? number
---@return boolean
function btnp(button, player) end

---@param id number
---@param channel? number
---@param offset? number
---@param length? number
function sfx(id, channel, offset, length) end

---@param pattern number
---@param fade? number
---@param channels? number
function music(pattern, fade, channels) end

---@param index number|nil
---@param label? string
---@param callback? fun(buttons:number):boolean?
function menuitem(index, label, callback) end

---@param id string
---@return boolean
function cartdata(id) end

---@param slot number
---@return number
function dget(slot) end

---@param slot number
---@param value number
function dset(slot, value) end

---@param channel number
---@param address number
---@param length number
function serial(channel, address, length) end

---@param entry function
---@return thread
function cocreate(entry) end

---@param routine thread
---@param ... any
---@return boolean,...any
function coresume(routine, ...) end

---@param routine thread
---@return 'running'|'suspended'|'normal'|'dead'
function costatus(routine) end

---@param ... any
---@return ...any
function yield(...) end
