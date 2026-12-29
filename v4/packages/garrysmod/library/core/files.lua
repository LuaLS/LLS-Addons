---@meta

file = {}

---@param name string
---@param content string
---@return boolean
function file.Append(name, content) end

---@param path string
---@param gamePath string
---@param callback fun(path:string,gamePath:string,status:number,data:string)
---@param sync? boolean
---@return number
function file.AsyncRead(path, gamePath, callback, sync) end

---@param path string
function file.CreateDir(path) end

---@param path string
---@param gamePath? string
---@return boolean
function file.Delete(path, gamePath) end

---@param path string
---@param gamePath string
---@return boolean
function file.Exists(path, gamePath) end

---@param pattern string
---@param gamePath string
---@param sorting? string
---@return ...([table,table]|[nil,nil])
function file.Find(pattern, gamePath, sorting) end

---@param path string
---@param gamePath string
---@return boolean
function file.IsDir(path, gamePath) end

---@param path string
---@param mode string
---@param gamePath? string
---@return File?
function file.Open(path, mode, gamePath) end

---@param path string
---@param gamePath? string|boolean
---@return string?
function file.Read(path, gamePath) end

---@param old string
---@param new string
---@return boolean
function file.Rename(old, new) end

---@param path string
---@param gamePath string
---@return number
function file.Size(path, gamePath) end

---@param path string
---@param gamePath string
---@return number
function file.Time(path, gamePath) end

---@param name string
---@param content string
---@return boolean
function file.Write(name, content) end

---@class File
local File = {}

function File:Close() end

---@return boolean
function File:EndOfFile() end

function File:Flush() end

---@param bytes number
---@return string?
function File:Read(bytes) end

---@return string?
function File:ReadLine() end

---@param offset number
function File:Seek(offset) end

---@return number
function File:Size() end

---@param bytes number
function File:Skip(bytes) end

---@return number
function File:Tell() end

---@param data string
function File:Write(data) end

---@return boolean
function File:ReadBool() end

---@param value boolean
function File:WriteBool(value) end

---@return number
function File:ReadByte() end

---@param value number
function File:WriteByte(value) end

---@return number
function File:ReadDouble() end

---@param value number
function File:WriteDouble(value) end

---@return number
function File:ReadFloat() end

---@param value number
function File:WriteFloat(value) end

---@return number
function File:ReadLong() end

---@param value number
function File:WriteLong(value) end

---@return number
function File:ReadShort() end

---@param value number
function File:WriteShort(value) end

---@return string
function File:ReadUInt64() end

---@param value string
function File:WriteUInt64(value) end

---@return number
function File:ReadULong() end

---@param value number
function File:WriteULong(value) end

---@return number
function File:ReadUShort() end

---@param value number
function File:WriteUShort(value) end
