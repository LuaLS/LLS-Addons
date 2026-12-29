---@meta

---@alias LuaFileSystem.AttributeMode 'file'|'directory'|'link'|'socket'|'named pipe'|'char device'|'block device'|'other'
---@alias(local) LuaFileSystem.IntegerKey 'dev'|'ino'|'nlink'|'uid'|'gid'|'rdev'|'access'|'modification'|'change'|'size'|'blocks'|'blksize'
---@alias(local) LuaFileSystem.Result<T> [T] | [nil, string, integer]
---@alias(local) LuaFileSystem.Status [true] | [nil, string]

---@class LuaFileSystem.Attributes
---@field mode LuaFileSystem.AttributeMode
---@field dev integer
---@field ino integer
---@field nlink integer
---@field uid integer
---@field gid integer
---@field rdev integer
---@field access integer
---@field modification integer
---@field change integer
---@field size integer
---@field permissions string
---@field blocks? integer # Unavailable on Windows.
---@field blksize? integer # Unavailable on Windows.

---@class LuaFileSystem.LinkAttributes: LuaFileSystem.Attributes
---@field target? string

---@alias(local) LuaFileSystem.Entry [string] | [] | [nil, string]
---@alias(local) LuaFileSystem.Iterator fun(directory: LuaFileSystem.Directory, previous?: string): (...LuaFileSystem.Entry)

---@class LuaFileSystem.Directory: userdata
local directory = {}

---Read one name. Reaching the end closes the directory.
---@return ...LuaFileSystem.Entry
function directory:next() end

---Stop reading and release the directory handle.
function directory:close() end

---@class LuaFileSystem.Lock: userdata
local lock = {}

---Release the lock and remove its marker.
function lock:free() end

---@class(local) LuaFileSystem.Module
---@field _DESCRIPTION string
---@field _VERSION string
lfs = {}

---Follow symbolic links and read one attribute or the full record.
---The output table stays unchanged if the lookup fails.
---@overload fun(path: string, name?: nil): (...LuaFileSystem.Result<LuaFileSystem.Attributes>)
---@overload fun(path: string, name: 'mode'): (...LuaFileSystem.Result<LuaFileSystem.AttributeMode>)
---@overload fun(path: string, name: 'permissions'): (...LuaFileSystem.Result<string>)
---@overload fun(path: string, name: LuaFileSystem.IntegerKey): (...LuaFileSystem.Result<integer>)
---@param path string
---@param output table
---@writes output: { mode?: LuaFileSystem.AttributeMode, dev?: integer, ino?: integer, nlink?: integer, uid?: integer, gid?: integer, rdev?: integer, access?: integer, modification?: integer, change?: integer, size?: integer, permissions?: string, blocks?: integer, blksize?: integer }
---@return ...LuaFileSystem.Result<LuaFileSystem.Attributes>
function lfs.attributes(path, output) end

---Inspect the link itself. Reading its target can fail independently.
---@overload fun(path: string, name?: nil): (...LuaFileSystem.Result<LuaFileSystem.LinkAttributes>)
---@overload fun(path: string, name: 'mode'): (...LuaFileSystem.Result<LuaFileSystem.AttributeMode>)
---@overload fun(path: string, name: 'permissions'|'target'): (...LuaFileSystem.Result<string>)
---@overload fun(path: string, name: LuaFileSystem.IntegerKey): (...LuaFileSystem.Result<integer>)
---@param path string
---@param output table
---@writes output: { mode?: LuaFileSystem.AttributeMode, dev?: integer, ino?: integer, nlink?: integer, uid?: integer, gid?: integer, rdev?: integer, access?: integer, modification?: integer, change?: integer, size?: integer, permissions?: string, blocks?: integer, blksize?: integer, target?: string }
---@return ...LuaFileSystem.Result<LuaFileSystem.LinkAttributes>
function lfs.symlinkattributes(path, output) end

---Change the process working directory.
---@param path string
---@return ...LuaFileSystem.Status
function lfs.chdir(path) end

---Read the process working directory.
---@return ...([string] | [nil, string] | [nil, string, integer])
function lfs.currentdir() end

---Open a directory for iteration. Lua 5.4 and later also receive a closing handle.
---POSIX raises on open failure. Windows may report failure on the first read.
---@param path string
---@return ...([LuaFileSystem.Iterator, LuaFileSystem.Directory] | [LuaFileSystem.Iterator, LuaFileSystem.Directory, nil, LuaFileSystem.Directory])
function lfs.dir(path) end

---Create a hard link by default, or a symbolic link when requested.
---@param target string
---@param path string
---@param symbolic? boolean
---@return ...([true] | [nil, string] | [nil, string, integer])
function lfs.link(target, path, symbolic) end

---Try to lock a byte range without waiting. Windows treats both lock modes alike.
---@param file Lua.File
---@param mode 'r'|'w'|'u' # Read, write, or unlock.
---@param start? integer
---@param length? integer
---@return ...LuaFileSystem.Status
function lfs.lock(file, mode, start, length) end

---Release a byte range previously locked on this file.
---@param file Lua.File
---@param start? integer
---@param length? integer
---@return ...LuaFileSystem.Status
function lfs.unlock(file, start, length) end

---Acquire a directory lock using lockfile.lfs inside the directory.
---@param path string
---@return ...([LuaFileSystem.Lock] | [nil, string])
function lfs.lock_dir(path) end

---Create one directory under an existing parent.
---@param path string
---@return ...LuaFileSystem.Result<true>
function lfs.mkdir(path) end

---Remove an empty directory.
---@param path string
---@return ...LuaFileSystem.Result<true>
function lfs.rmdir(path) end

---Switch a stream's translation mode on Windows. POSIX always reports binary.
---@param file Lua.File
---@param mode 'binary'|'text'
---@return ...([true, 'binary'|'text'|nil] | [nil, string, integer])
function lfs.setmode(file, mode) end

---Set both timestamps to the current time when called with the path alone.
---@param path string
---@param access? number
---@param modification? integer # Defaults to the supplied access time.
---@return ...LuaFileSystem.Result<true>
function lfs.touch(path, access, modification) end

return lfs
