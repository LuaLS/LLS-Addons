---@meta

---@alias luvit.fs.Error string|luvit.core.Error

---@alias luvit.fs.Scan fun(): string?, string?

---@class luvit.fs.Stat
---@field size integer
---@field type string
---@field mode integer
---@field ino integer
---@field dev integer
---@field uid integer
---@field gid integer
---@field nlink integer
---@field atime {sec: integer, nsec: integer}
---@field mtime {sec: integer, nsec: integer}
---@field ctime {sec: integer, nsec: integer}
---@field birthtime {sec: integer, nsec: integer}

---@class luvit.fs.Options
---@field fd? integer
---@field flags? string
---@field mode? integer
---@field offset? integer
---@field length? integer
---@field chunkSize? integer

---@class luvit.fs.ReadStream: luvit.stream.Readable
---@field fd integer?
---@field path string?
local ReadStream = {}

---@param path string|nil
---@param options? luvit.fs.Options
---@return luvit.fs.ReadStream
function ReadStream:new(path, options) end

---@param callback? function
function ReadStream:open(callback) end

function ReadStream:close() end

---@param err? any
function ReadStream:destroy(err) end

---@class luvit.fs.WriteStream: luvit.stream.Writable
---@field fd integer?
---@field path string?
local WriteStream = {}

---@param path string|nil
---@param options? luvit.fs.Options
---@return luvit.fs.WriteStream
function WriteStream:new(path, options) end

---@param callback? function
function WriteStream:open(callback) end

function WriteStream:close() end

function WriteStream:destroy() end

---@class luvit.fs.WriteStreamSync: luvit.fs.WriteStream
local WriteStreamSync = {}

---@param path string|nil
---@param options? luvit.fs.Options
---@return luvit.fs.WriteStreamSync
function WriteStreamSync:new(path, options) end

local fs = { ReadStream = ReadStream, WriteStream = WriteStream, WriteStreamSync = WriteStreamSync }

---@param path string
---@param options? luvit.fs.Options
---@return luvit.fs.ReadStream
function fs.createReadStream(path, options) end

---@param path string
---@param options? luvit.fs.Options
---@return luvit.fs.WriteStream
function fs.createWriteStream(path, options) end

---@param path string
---@param mode? integer|string
---@return boolean?
---@return string?
function fs.mkdirpSync(path, mode) end

---@param path string
---@param callback fun(err:string?,exists:boolean)
function fs.exists(path, callback) end

---@param path string
---@return boolean
---@return string?
function fs.existsSync(path) end

---@param path string
---@param data string
---@param callback? fun(err:string?)
function fs.appendFile(path, data, callback) end

---@param path string
---@param data string
---@return string?
function fs.appendFileSync(path, data) end

---@param path string
---@param flags? string|integer
---@param mode? integer|string
---@return integer?
---@return string?
function fs.openSync(path, flags, mode) end

---@overload fun(path: string, callback: fun(err:luvit.fs.Error?,result:integer?))
---@overload fun(path: string, thread: thread): (integer?, luvit.fs.Error?)
---@overload fun(path: string, flags: string|integer, callback: fun(err:luvit.fs.Error?,result:integer?))
---@overload fun(path: string, flags: string|integer, thread: thread): (integer?, luvit.fs.Error?)
---@overload fun(path: string, flags: string|integer, mode: integer|string, thread: thread): (integer?, luvit.fs.Error?)
---@param path string
---@param flags? string|integer
---@param mode? integer|string
---@param callback? fun(err:luvit.fs.Error?,result:integer?)
function fs.open(path, flags, mode, callback) end

---@param fd integer
---@return boolean?
---@return string?
function fs.closeSync(fd) end

---@overload fun(fd: integer, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.close(fd, callback) end

---@param fd integer
---@return boolean?
---@return string?
function fs.fsyncSync(fd) end

---@overload fun(fd: integer, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.fsync(fd, callback) end

---@param fd integer
---@return boolean?
---@return string?
function fs.fdatasyncSync(fd) end

---@overload fun(fd: integer, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.fdatasync(fd, callback) end

---@param fd integer
---@param size? integer
---@param offset? integer
---@return string?
---@return string?
function fs.readSync(fd, size, offset) end

---@overload fun(fd: integer, callback: fun(err:luvit.fs.Error?,result:string?))
---@overload fun(fd: integer, thread: thread): (string?, luvit.fs.Error?)
---@overload fun(fd: integer, size: integer, callback: fun(err:luvit.fs.Error?,result:string?))
---@overload fun(fd: integer, size: integer, thread: thread): (string?, luvit.fs.Error?)
---@overload fun(fd: integer, size: integer, offset: integer, thread: thread): (string?, luvit.fs.Error?)
---@param fd integer
---@param size? integer
---@param offset? integer
---@param callback? fun(err:luvit.fs.Error?,result:string?)
function fs.read(fd, size, offset, callback) end

---@param fd integer
---@param offset integer
---@param data string
---@return integer?
---@return string?
function fs.writeSync(fd, offset, data) end

---@overload fun(fd: integer, offset: integer, data: string, thread: thread): (integer?, luvit.fs.Error?)
---@param fd integer
---@param offset integer
---@param data string
---@param callback? fun(err:luvit.fs.Error?,result:integer?)
function fs.write(fd, offset, data, callback) end

---@param path string
---@return boolean?
---@return string?
function fs.unlinkSync(path) end

---@overload fun(path: string, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?)
function fs.unlink(path, callback) end

---@param path string
---@return boolean?
---@return string?
function fs.rmdirSync(path) end

---@overload fun(path: string, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?)
function fs.rmdir(path, callback) end

---@param path string
---@param mode? integer|string
---@return boolean?
---@return string?
function fs.mkdirSync(path, mode) end

---@overload fun(path: string, callback: fun(err:luvit.fs.Error?))
---@overload fun(path: string, thread: thread): (nil, luvit.fs.Error?)
---@overload fun(path: string, mode: integer|string, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param mode? integer|string
---@param callback? fun(err:luvit.fs.Error?)
function fs.mkdir(path, mode, callback) end

---@param template string
---@return string?
---@return string?
function fs.mkdtempSync(template) end

---@overload fun(template: string, thread: thread): (string?, luvit.fs.Error?)
---@param template string
---@param callback? fun(err:luvit.fs.Error?,result:string?)
function fs.mkdtemp(template, callback) end

---@param path string
---@return string[]
function fs.readdirSync(path) end

---@overload fun(path: string, thread: thread): (string[]?, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?,result:string[]?)
function fs.readdir(path, callback) end

---@param path string
---@return luvit.fs.Scan
function fs.scandirSync(path) end

---@overload fun(path: string, thread: thread): (luvit.fs.Scan?, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?,result:luvit.fs.Scan?)
function fs.scandir(path, callback) end

---@param path string
---@return luvit.fs.Stat?
---@return string?
function fs.statSync(path) end

---@overload fun(path: string, thread: thread): (luvit.fs.Stat?, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?,result:luvit.fs.Stat?)
function fs.stat(path, callback) end

---@param path string
---@return luvit.fs.Stat?
---@return string?
function fs.lstatSync(path) end

---@overload fun(path: string, thread: thread): (luvit.fs.Stat?, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?,result:luvit.fs.Stat?)
function fs.lstat(path, callback) end

---@param fd integer
---@return luvit.fs.Stat?
---@return string?
function fs.fstatSync(fd) end

---@overload fun(fd: integer, thread: thread): (luvit.fs.Stat?, luvit.fs.Error?)
---@param fd integer
---@param callback? fun(err:luvit.fs.Error?,result:luvit.fs.Stat?)
function fs.fstat(fd, callback) end

---@param path string
---@param newPath string
---@return boolean?
---@return string?
function fs.renameSync(path, newPath) end

---@overload fun(path: string, newPath: string, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param newPath string
---@param callback? fun(err:luvit.fs.Error?)
function fs.rename(path, newPath, callback) end

---@param path string
---@param newPath string
---@return boolean?
---@return string?
function fs.linkSync(path, newPath) end

---@overload fun(path: string, newPath: string, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param newPath string
---@param callback? fun(err:luvit.fs.Error?)
function fs.link(path, newPath, callback) end

---@param fd integer
---@param offset? integer
---@return boolean?
---@return string?
function fs.ftruncateSync(fd, offset) end

---@overload fun(fd: integer, callback: fun(err:luvit.fs.Error?))
---@overload fun(fd: integer, thread: thread): (nil, luvit.fs.Error?)
---@overload fun(fd: integer, offset: integer, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param offset? integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.ftruncate(fd, offset, callback) end

---@param path string
---@param offset? integer
---@return boolean?
---@return string?
function fs.truncateSync(path, offset) end

---@overload fun(path: string, callback: fun(err:luvit.fs.Error?))
---@overload fun(path: string, thread: thread): (nil, luvit.fs.Error?)
---@overload fun(path: string, offset: integer, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param offset? integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.truncate(path, offset, callback) end

---@param outFd integer
---@param inFd integer
---@param offset integer
---@param length integer
---@return integer?
---@return string?
function fs.sendfileSync(outFd, inFd, offset, length) end

---@overload fun(outFd: integer, inFd: integer, offset: integer, length: integer, thread: thread): (integer?, luvit.fs.Error?)
---@param outFd integer
---@param inFd integer
---@param offset integer
---@param length integer
---@param callback? fun(err:luvit.fs.Error?,result:integer?)
function fs.sendfile(outFd, inFd, offset, length, callback) end

---@param path string
---@param flags? string|integer
---@return boolean?
---@return string?
function fs.accessSync(path, flags) end

---@overload fun(path: string, callback: fun(err:luvit.fs.Error?))
---@overload fun(path: string, thread: thread): (nil, luvit.fs.Error?)
---@overload fun(path: string, flags: string|integer, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param flags? string|integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.access(path, flags, callback) end

---@param path string
---@param mode integer
---@return boolean?
---@return string?
function fs.chmodSync(path, mode) end

---@overload fun(path: string, mode: integer, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param mode integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.chmod(path, mode, callback) end

---@param fd integer
---@param mode integer
---@return boolean?
---@return string?
function fs.fchmodSync(fd, mode) end

---@overload fun(fd: integer, mode: integer, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param mode integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.fchmod(fd, mode, callback) end

---@param path string
---@param atime number
---@param mtime number
---@return boolean?
---@return string?
function fs.utimeSync(path, atime, mtime) end

---@overload fun(path: string, atime: number, mtime: number, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param atime number
---@param mtime number
---@param callback? fun(err:luvit.fs.Error?)
function fs.utime(path, atime, mtime, callback) end

---@param fd integer
---@param atime number
---@param mtime number
---@return boolean?
---@return string?
function fs.futimeSync(fd, atime, mtime) end

---@overload fun(fd: integer, atime: number, mtime: number, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param atime number
---@param mtime number
---@param callback? fun(err:luvit.fs.Error?)
function fs.futime(fd, atime, mtime, callback) end

---@param path string
---@param newPath string
---@param options? table
---@return boolean?
---@return string?
function fs.symlinkSync(path, newPath, options) end

---@overload fun(path: string, newPath: string, callback: fun(err:luvit.fs.Error?))
---@overload fun(path: string, newPath: string, thread: thread): (nil, luvit.fs.Error?)
---@overload fun(path: string, newPath: string, options: table, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param newPath string
---@param options? table
---@param callback? fun(err:luvit.fs.Error?)
function fs.symlink(path, newPath, options, callback) end

---@param path string
---@return string?
---@return string?
function fs.readlinkSync(path) end

---@overload fun(path: string, thread: thread): (string?, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?,result:string?)
function fs.readlink(path, callback) end

---@param path string
---@param uid integer
---@param gid integer
---@return boolean?
---@return string?
function fs.chownSync(path, uid, gid) end

---@overload fun(path: string, uid: integer, gid: integer, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param uid integer
---@param gid integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.chown(path, uid, gid, callback) end

---@param fd integer
---@param uid integer
---@param gid integer
---@return boolean?
---@return string?
function fs.fchownSync(fd, uid, gid) end

---@overload fun(fd: integer, uid: integer, gid: integer, thread: thread): (nil, luvit.fs.Error?)
---@param fd integer
---@param uid integer
---@param gid integer
---@param callback? fun(err:luvit.fs.Error?)
function fs.fchown(fd, uid, gid, callback) end

---@param path string
---@return string|false|nil
---@return string?
function fs.readFileSync(path) end

---@overload fun(path: string, thread: thread): (string?, luvit.fs.Error?)
---@param path string
---@param callback? fun(err:luvit.fs.Error?,result:string?)
function fs.readFile(path, callback) end

---@param path string
---@param data string
---@return boolean
---@return string?
function fs.writeFileSync(path, data) end

---@overload fun(path: string, data: string, thread: thread): (nil, luvit.fs.Error?)
---@param path string
---@param data string
---@param callback? fun(err:luvit.fs.Error?)
function fs.writeFile(path, data, callback) end

return fs
