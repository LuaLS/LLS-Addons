---@meta

bit = {}

---@param s string
---@return string?
function bit.compress(s) end

---@param s string
---@param maxSize? number
---@return string?
function bit.decompress(s, maxSize) end

---@param s string
---@return string
function bit.md5(s) end

---@param s string
---@return string
function bit.sha1(s) end

---@param s string
---@return string
function bit.sha256(s) end

---@param s string
---@return table
function bit.stringToTable(s) end

---@param stream? string
---@param i? number
---@param endian? string
---@return StringStream
function bit.stringstream(stream, i, endian) end

---@param t table
---@return string
function bit.tableToString(t) end
