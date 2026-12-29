---@meta

file = {}

---@param path string
---@param data string
function file.append(path, data) end

---@param path string
---@param callback function
---@return number
function file.asyncRead(path, callback) end

---@param path string
---@param callback function
---@return number
function file.asyncReadInGame(path, callback) end

---@param path string
function file.createDir(path) end

---@param path string
---@param recursive? boolean
---@return boolean?
function file.delete(path, recursive) end

---@param filename string
---@return boolean?
function file.deleteTemp(filename) end

---@param path string
---@return boolean?
function file.exists(path) end

---@param path string
---@return boolean?
function file.existsInGame(path) end

---@param filename string
---@return string?
function file.existsTemp(filename) end

---@param path string
---@param sorting? string
---@return table, table
function file.find(path, sorting) end

---@param path string
---@param sorting? string
---@return table, table
function file.findInGame(path, sorting) end

---@return number
function file.getWriteTempBurstBytes() end

---@param path string
---@return boolean
function file.isDir(path) end

---@param path string
---@param mode string
---@return File?
function file.open(path, mode) end

---@param path string
---@param mode string
---@return File?
function file.openInGame(path, mode) end

---@param path string
---@return string?
function file.read(path) end

---@param path string
---@return string?
function file.readInGame(path) end

---@param filename string
---@return string?
function file.readTemp(filename) end

---@param path string
---@param newPath string
---@return boolean?
function file.rename(path, newPath) end

---@param path string
---@return number
function file.size(path) end

---@param path string
---@return number
function file.time(path) end

---@param path string
---@param data string
function file.write(path, data) end

---@param filename string
---@param data string
---@return string
function file.writeTemp(filename, data) end
