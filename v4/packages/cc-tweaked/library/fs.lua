---@meta

---@alias ccTweaked.fs.Whence 'set'|'cur'|'end'
---@alias ccTweaked.fs.Mode 'r'|'rb'|'w'|'wb'|'a'|'ab'|'r+'|'w+'|'r+b'|'w+b'
---@alias ccTweaked.os.ASCII integer

---@class ccTweaked.fs.Attributes
---@field created integer
---@field modified integer
---@field modification integer
---@field size integer
---@field isDir boolean
---@field isReadOnly boolean

---@class ccTweaked.fs.CompletionOptions
---@field include_files? boolean
---@field include_dirs? boolean
---@field include_hidden? boolean

---@class ccTweaked.fs.BaseHandle
local BaseHandle = {}

function BaseHandle.close() end

---@param whence? ccTweaked.fs.Whence
---@param offset? integer
---@return ...([integer]|[nil,string])
function BaseHandle.seek(whence, offset) end

---@class ccTweaked.fs.ReadHandle: ccTweaked.fs.BaseHandle
local ReadHandle = {}

---@param count? integer
---@return string?
function ReadHandle.read(count) end

---@return string?
function ReadHandle.readAll() end

---@param withTrailing? boolean
---@return string?
function ReadHandle.readLine(withTrailing) end

---@class ccTweaked.fs.WriteHandle: ccTweaked.fs.BaseHandle
local WriteHandle = {}

---@param value string|number
function WriteHandle.write(value) end

---@param value string|number
function WriteHandle.writeLine(value) end

function WriteHandle.flush() end

---@class ccTweaked.fs.ReadWriteHandle: ccTweaked.fs.ReadHandle
local ReadWriteHandle = {}

---@param value string|number
function ReadWriteHandle.write(value) end

---@param value string|number
function ReadWriteHandle.writeLine(value) end

function ReadWriteHandle.flush() end

---@class ccTweaked.fs.BinaryReadHandle: ccTweaked.fs.BaseHandle
local BinaryReadHandle = {}

---@overload fun(count: integer): string?
---@return ccTweaked.os.ASCII?
function BinaryReadHandle.read() end

---@return string?
function BinaryReadHandle.readAll() end

---@param withTrailing? boolean
---@return string?
function BinaryReadHandle.readLine(withTrailing) end

---@class ccTweaked.fs.BinaryWriteHandle: ccTweaked.fs.BaseHandle
local BinaryWriteHandle = {}

---@param value string|number
function BinaryWriteHandle.write(value) end

---@param value string|number
function BinaryWriteHandle.writeLine(value) end

function BinaryWriteHandle.flush() end

---@class ccTweaked.fs.BinaryReadWriteHandle: ccTweaked.fs.BinaryReadHandle
local BinaryReadWriteHandle = {}

---@param value string|number
function BinaryReadWriteHandle.write(value) end

---@param value string|number
function BinaryReadWriteHandle.writeLine(value) end

function BinaryReadWriteHandle.flush() end

fs = {}

---@overload fun(path: string, mode: 'w'): (...([ccTweaked.fs.WriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'a'): (...([ccTweaked.fs.WriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'r+'): (...([ccTweaked.fs.ReadWriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'w+'): (...([ccTweaked.fs.ReadWriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'rb'): (...([ccTweaked.fs.BinaryReadHandle]|[nil,string]))
---@overload fun(path: string, mode: 'wb'): (...([ccTweaked.fs.BinaryWriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'ab'): (...([ccTweaked.fs.BinaryWriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'r+b'): (...([ccTweaked.fs.BinaryReadWriteHandle]|[nil,string]))
---@overload fun(path: string, mode: 'w+b'): (...([ccTweaked.fs.BinaryReadWriteHandle]|[nil,string]))
---@param path string
---@param mode 'r'
---@return ...([ccTweaked.fs.ReadHandle]|[nil,string])
function fs.open(path, mode) end

---@param path string
---@return string[]
function fs.list(path) end

---@param base string
---@param ... string
---@return string
function fs.combine(base, ...) end

---@param path string
---@return string
function fs.getName(path) end

---@param path string
---@return string
function fs.getDir(path) end

---@param path string
---@return integer
function fs.getSize(path) end

---@param path string
---@return boolean
function fs.exists(path) end

---@param path string
---@return boolean
function fs.isDir(path) end

---@param path string
---@return boolean
function fs.isReadOnly(path) end

---@param path string
function fs.makeDir(path) end

---@param source string
---@param destination string
function fs.move(source, destination) end

---@param source string
---@param destination string
function fs.copy(source, destination) end

---@param path string
function fs.delete(path) end

---@param path string
---@return string?
function fs.getDrive(path) end

---@param path string
---@return integer|'unlimited'
function fs.getFreeSpace(path) end

---@param path string
---@return integer?
function fs.getCapacity(path) end

---@param path string
---@return ccTweaked.fs.Attributes
function fs.attributes(path) end

---@overload fun(partial: string, location: string, options: ccTweaked.fs.CompletionOptions): string[]
---@param partial string
---@param location string
---@param includeFiles? boolean
---@param includeDirs? boolean
---@return string[]
function fs.complete(partial, location, includeFiles, includeDirs) end

---@param pattern string
---@return string[]
function fs.find(pattern) end

---@param path string
---@return boolean
function fs.isDriveRoot(path) end
