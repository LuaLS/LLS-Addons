---@meta

love.filesystem = {}

---@param filename string
---@param data string|love.Data
---@param size? number
---@return ...([true]|[nil,string])
function love.filesystem.append(filename, data, size) end

---@return boolean
function love.filesystem.areSymlinksEnabled() end

---@param name string
---@return boolean
function love.filesystem.createDirectory(name) end

---@param filename string
---@return boolean
function love.filesystem.exists(filename) end

---@return string
function love.filesystem.getAppdataDirectory() end

---@return string
function love.filesystem.getCRequirePath() end

---@param path string
---@return string[]
function love.filesystem.getDirectoryItems(path) end

---@return string
function love.filesystem.getExecutablePath() end

---@return string
function love.filesystem.getIdentity() end

---@overload fun(path: string, kind: love.FileType, info?: table): love.FileInfo?
---@param path string
---@param info? table
---@return love.FileInfo?
function love.filesystem.getInfo(path, info) end

---@param filename string
---@return ...([number]|[nil,string])
function love.filesystem.getLastModified(filename) end

---@param filepath string
---@return string
function love.filesystem.getRealDirectory(filepath) end

---@return string
function love.filesystem.getRequirePath() end

---@return string
function love.filesystem.getSaveDirectory() end

---@param filename string
---@return ...([number]|[nil,string])
function love.filesystem.getSize(filename) end

---@return string
function love.filesystem.getSource() end

---@return string
function love.filesystem.getSourceBaseDirectory() end

---@return string
function love.filesystem.getUserDirectory() end

---@return string
function love.filesystem.getWorkingDirectory() end

---@param executable string
function love.filesystem.init(executable) end

---@param path string
---@return boolean
function love.filesystem.isDirectory(path) end

---@param filename string
---@return boolean
function love.filesystem.isFile(filename) end

---@return boolean
function love.filesystem.isFused() end

---@param path string
---@return boolean
function love.filesystem.isSymlink(path) end

---@param name string
---@return fun():string?
function love.filesystem.lines(name) end

---@param name string
---@return ...([function]|[nil,string])
function love.filesystem.load(name) end

---@overload fun(archive: love.Data, name: string, mountpoint: string, append?: boolean): boolean
---@param archive string|love.FileData|love.DroppedFile
---@param mountpoint string
---@param append? boolean
---@return boolean
function love.filesystem.mount(archive, mountpoint, append) end

---@param filename string
---@param mode? love.FileMode
---@return love.File
function love.filesystem.newFile(filename, mode) end

---@overload fun(file: string|love.File): (...([love.FileData]|[nil,string]))
---@param contents string|love.Data
---@param filename string
---@return love.FileData
function love.filesystem.newFileData(contents, filename) end

---@overload fun(container: 'string', filename: string, size?: number): (...([string,number]|[nil,string]))
---@overload fun(container: 'data', filename: string, size?: number): (...([love.FileData,number]|[nil,string]))
---@param filename string
---@param size? number
---@return ...([string,number]|[nil,string])
function love.filesystem.read(filename, size) end

---@param filename string
---@return boolean
function love.filesystem.remove(filename) end

---@param paths string
function love.filesystem.setCRequirePath(paths) end

---@param fused boolean
function love.filesystem.setFused(fused) end

---@param name string
---@param append? boolean
function love.filesystem.setIdentity(name, append) end

---@param paths string
function love.filesystem.setRequirePath(paths) end

---@param path string
function love.filesystem.setSource(path) end

---@param enabled boolean
function love.filesystem.setSymlinksEnabled(enabled) end

---@param archive string|love.Data|love.DroppedFile
---@return boolean
function love.filesystem.unmount(archive) end

---@param filename string
---@param data string|love.Data
---@param size? number
---@return ...([true]|[nil,string])
function love.filesystem.write(filename, data, size) end

return love.filesystem
