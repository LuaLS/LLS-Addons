---@meta

---@alias luvit.readline.Callback fun(err: any, line: string|false|nil, reason: string?)

---@class luvit.readline.History
---@field [integer] string
local History = {}

---@param line string
---@return boolean
function History:add(line) end

---@param length integer
---@return boolean
function History:setMaxLength(length) end

---@return boolean
function History:clean() end

---@return string
function History:dump() end

---@param data string
function History:load(data) end

---@param line string
function History:updateLastLine(line) end

---@return luvit.readline.History
function History.new() end

---@class luvit.readline.Editor
---@field history luvit.readline.History
---@field line luvit.ustring
---@field position integer
local Editor = {}

---@param prompt string
---@param callback luvit.readline.Callback
function Editor:readLine(prompt, callback) end

---@param line string
function Editor:insertAbove(line) end

---@param character string
function Editor:insert(character) end

---@param delta integer
function Editor:getHistory(delta) end

function Editor:refreshLine() end

function Editor:moveLeft() end

function Editor:moveRight() end

function Editor:backspace() end

function Editor:delete() end

function Editor:swap() end

function Editor:deleteLine() end

function Editor:deleteEnd() end

function Editor:moveHome() end

function Editor:moveEnd() end

function Editor:deleteWord() end

function Editor:jumpLeft() end

function Editor:jumpRight() end

function Editor:clearScreen() end

function Editor:beep() end

function Editor:complete() end

---@param key string
---@return string|boolean|nil
---@return string?
function Editor:onKey(key) end

---@param options? table
---@return luvit.readline.Editor
function Editor.new(options) end

local readline = { History = History, Editor = Editor }

---@overload fun(prompt: string, callback: luvit.readline.Callback): luvit.readline.Editor
---@param prompt string
---@param options table|nil
---@param callback luvit.readline.Callback
---@return luvit.readline.Editor
function readline.readLine(prompt, options, callback) end

return readline
