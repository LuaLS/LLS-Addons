---@meta

lovr.filesystem = {}

---@param filename string
---@param content string|Blob
---@return ...([true]|[false,string])
function lovr.filesystem.append(filename, content) end

---@param path string
---@return ...([true]|[false,string])
function lovr.filesystem.createDirectory(path) end

---@return string|nil
function lovr.filesystem.getAppdataDirectory() end

---@return ...([string,string?]|[nil,nil])
function lovr.filesystem.getBundlePath() end

---@param path string
---@return string[]?
function lovr.filesystem.getDirectoryItems(path) end

---@return string|nil
function lovr.filesystem.getExecutablePath() end

---@return string|nil
function lovr.filesystem.getIdentity() end

---@param path string
---@return ...([number]|[nil,string])
function lovr.filesystem.getLastModified(path) end

---@param path string
---@return string|nil
function lovr.filesystem.getRealDirectory(path) end

---@return string
function lovr.filesystem.getRequirePath() end

---@return string
function lovr.filesystem.getSaveDirectory() end

---@param file string
---@return ...([number]|[nil,string])
function lovr.filesystem.getSize(file) end

---@return string|nil
function lovr.filesystem.getSource() end

---@return string|nil
function lovr.filesystem.getUserDirectory() end

---@return string|nil
function lovr.filesystem.getWorkingDirectory() end

---@param path string
---@return boolean
function lovr.filesystem.isDirectory(path) end

---@param path string
---@return boolean
function lovr.filesystem.isFile(path) end

---@return boolean
function lovr.filesystem.isFused() end

---@param filename string
---@param mode? string
---@return ...([function]|[nil,string])
function lovr.filesystem.load(filename, mode) end

---@param path string
---@param mountpoint? string
---@param append? boolean
---@param root? string
---@return ...([true]|[false,string])
function lovr.filesystem.mount(path, mountpoint, append, root) end

---@param filename string
---@return ...([Blob]|[nil,string])
function lovr.filesystem.newBlob(filename) end

---@param path string
---@param mode OpenMode
---@return ...([File]|[nil,string])
function lovr.filesystem.newFile(path, mode) end

---@param filename string
---@return ...([string]|[nil,string])
function lovr.filesystem.read(filename) end

---@param path string
---@return ...([true]|[false,string])
function lovr.filesystem.remove(path) end

---@param identity string
function lovr.filesystem.setIdentity(identity) end

---@param path? string
function lovr.filesystem.setRequirePath(path) end

---@param source string
function lovr.filesystem.setSource(source) end

---@param path string
---@return boolean
function lovr.filesystem.unmount(path) end

function lovr.filesystem.unwatch() end

function lovr.filesystem.watch() end

---@param filename string
---@param content string|Blob
---@return ...([true]|[false,string])
function lovr.filesystem.write(filename, content) end
