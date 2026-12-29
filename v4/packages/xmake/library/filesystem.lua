---@meta

---@class Path
local Path = {}

---@return string
function Path:str() end

---@return string
function Path:rawstr() end

---@return string
function Path:filename() end

---@return string
function Path:basename() end

---@return string
function Path:extension() end

---@param value XmakePath
---@return Path
function Path:set(value) end

---@return boolean
function Path:empty() end

---@param transform function
function Path:transform_set(transform) end

---@return Path
function Path:clone() end

---@return Path
function Path:normalize() end

---@return Path
function Path:unix() end

---@return Path
function Path:directory() end

---@param options? table
---@return Path
function Path:translate(options) end

---@param text string
---@return boolean
function Path:startswith(text) end

---@param text string
---@return boolean
function Path:endswith(text) end

---@param root? XmakePath
---@return Path
function Path:absolute(root) end

---@param root? XmakePath
---@return Path
function Path:relative(root) end

---@param ... XmakePath
---@return Path
function Path:join(...) end

---@return string[]
function Path:split() end

---@return string[]
function Path:splitenv() end

path = {}

---@param value XmakePath
---@param transform? function
---@return Path
function path.new(value, transform) end

---@param value any
---@return boolean
function path.instance_of(value) end

---@param value string
---@return string
function path.unix(value) end

---@param value string
---@return string
function path.cygwin(value) end

---@param value string
---@return string
function path.normalize(value) end

---@param value string
---@return string
function path.basename(value) end

---@param value string
---@return string
function path.pattern(value) end

---@param value string
---@return string
function path.cygwin_path(value) end

---@param value string
---@param options? table
---@return string
function path.translate(value, options) end

---@param value string
---@param separator? string
---@return string
function path.directory(value, separator) end

---@param value string
---@param separator? string
---@return string
function path.filename(value, separator) end

---@param value string
---@param root? string
---@return string
function path.absolute(value, root) end

---@param value string
---@param root? string
---@return string
function path.relative(value, root) end

---@param value string
---@param level? integer
---@return string
function path.extension(value, level) end

---@param first XmakePath
---@param ... XmakePath
---@return string
function path.join(first, ...) end

---@param value string
---@return string[]
function path.split(value) end

---@param value string
---@return string[]
function path.splitenv(value) end

---@return string
function path.sep() end

---@return string
function path.envsep() end

---@param values string[]
---@param separator? string
---@return string
function path.joinenv(values, separator) end

---@param value string
---@return boolean
function path.islastsep(value) end

---@class XmakeFile
local XmakeFile = {}

---@return integer
function XmakeFile:size() end

---@return integer
function XmakeFile:rawfd() end

---@return boolean
function XmakeFile:close() end

---@return boolean
function XmakeFile:flush() end

---@return boolean
function XmakeFile:isatty() end

---@return boolean
function XmakeFile:readable() end

---@param whence? string
---@param offset? integer
---@return integer
function XmakeFile:seek(whence, offset) end

---@param format? string|integer
---@param options? table
---@return any
function XmakeFile:read(format, options) end

---@param ... any
function XmakeFile:write(...) end

---@param format string
---@param ... any
function XmakeFile:print(format, ...) end

---@param format string
---@param ... any
function XmakeFile:printf(format, ...) end

---@param format string
---@param ... any
function XmakeFile:writef(format, ...) end

---@return any
function XmakeFile:load() end

---@param value any
---@param options? table
---@return boolean
function XmakeFile:save(value, options) end

---@class XmakeFileLock
local XmakeFileLock = {}

---@param options? table
function XmakeFileLock:lock(options) end

function XmakeFileLock:unlock() end

function XmakeFileLock:close() end

---@param file string
---@param pattern string
---@param replacement string|function
---@param options? table
---@return string
---@return integer
function io.gsub(file, pattern, replacement, options) end

---@param file string
---@param pattern string
---@param replacement string|function
---@param options? table
---@return string
---@return integer
function io.replace(file, pattern, replacement, options) end

---@param file string
---@param line integer
---@param text string
---@param options? table
---@return string
function io.insert(file, line, text, options) end

---@param source string
---@param destination string
---@param options? table
function io.convert(source, destination, options) end

---@param file string
---@return XmakeFile
function io.stdfile(file) end

---@param file string
---@param mode? string
---@param options? table
---@return XmakeFile
function io.open(file, mode, options) end

---@param file string
---@return XmakeFileLock
function io.openlock(file) end

---@param file string
---@param options? table
---@return any
function io.load(file, options) end

---@param file string
---@param value any
---@param options? table
function io.save(file, value, options) end

---@param file string
---@param options? table
---@return string
function io.readfile(file, options) end

---@return boolean
function io.readable() end

---@param file? XmakeFile
---@return boolean
function io.isatty(file) end

---@param file string
---@param data string
---@param options? table
function io.writefile(file, data, options) end

---@param file string
---@param ... any
function io.print(file, ...) end

---@param file string
---@param ... any
function io.printf(file, ...) end

---@param file string
---@param count? integer
---@param options? table
function io.cat(file, count, options) end

---@param file string
---@param count? integer
---@param options? table
function io.tail(file, count, options) end
