---@meta

---@alias ccTweaked.io.Format integer|'l'|'L'|'a'|'n'|'*l'|'*L'|'*a'|'*n'

---@class ccTweaked.fs.Handle
local Handle = {}

---@return ...([true]|[nil,string])
function Handle:close() end

---@return true
function Handle:flush() end

---@param ... ccTweaked.io.Format
---@return fun():string?
function Handle:lines(...) end

---@param format? ccTweaked.io.Format
---@param ... ccTweaked.io.Format
---@return string?
function Handle:read(format, ...) end

---@param ... string|number
---@return ...([ccTweaked.fs.Handle]|[nil,string])
function Handle:write(...) end

---@param mode string
---@param size? integer
function Handle:setvbuf(mode, size) end

---@param whence? ccTweaked.fs.Whence
---@param offset? integer
---@return ...([integer]|[nil,string])
function Handle:seek(whence, offset) end

io = {}

---@param filename string
---@param mode? ccTweaked.fs.Mode
---@return ...([ccTweaked.fs.Handle]|[nil,string])
function io.open(filename, mode) end

---@param file? ccTweaked.fs.Handle
---@return ...([true]|[nil,string])
function io.close(file) end

---@return true
function io.flush() end

---@param file? string|ccTweaked.fs.Handle
---@return ccTweaked.fs.Handle
function io.input(file) end

---@param file? string|ccTweaked.fs.Handle
---@return ccTweaked.fs.Handle
function io.output(file) end

---@param filename? string
---@param ... ccTweaked.io.Format
---@return fun():string?
function io.lines(filename, ...) end

---@param format? ccTweaked.io.Format
---@param ... ccTweaked.io.Format
---@return string?
function io.read(format, ...) end

---@param ... string|number
---@return ...([ccTweaked.fs.Handle]|[nil,string])
function io.write(...) end

---@param value any
---@return 'file'|'closed file'|nil
function io.type(value) end

---@type ccTweaked.fs.Handle
io.stdin = nil

---@type ccTweaked.fs.Handle
io.stdout = nil

---@type ccTweaked.fs.Handle
io.stderr = nil
