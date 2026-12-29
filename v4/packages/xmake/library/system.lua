---@meta

---@class XmakeProcessOptions
---@field curdir? string
---@field envs? table<string, string|string[]>
---@field stdout? string|XmakeFile
---@field stderr? string|XmakeFile
---@field stdin? string|XmakeFile
---@field shell? boolean
---@field [string] any

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function os.cp(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function os.mv(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function os.ln(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function os.vcp(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function os.vmv(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function os.vln(source, destination, options) end

---@param path XmakePath
---@param options? table
function os.rm(path, options) end

---@param path XmakePath
---@param options? table
function os.vrm(path, options) end

---@param path XmakePath
---@param options? table
function os.touch(path, options) end

---@param path XmakePath
---@param options? table
function os.rmdir(path, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
---@return boolean
---@return string?
function os.trycp(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
---@return boolean
---@return string?
function os.trymv(source, destination, options) end

---@param path XmakePath
---@param options? table
---@return boolean
---@return string?
function os.tryrm(path, options) end

---@param directory XmakePath
---@return string
function os.cd(directory) end

---@param directory XmakePath
function os.mkdir(directory) end

---@return string
function os.curdir() end

---@return string
function os.scriptdir() end

---@return string
function os.workingdir() end

---@return string
function os.programdir() end

---@return string
function os.programfile() end

---@return string
function os.projectdir() end

---@return string
function os.projectfile() end

---@return string
function os.nuldev() end

---@param options? table
---@return string
function os.tmpdir(options) end

---@param key? string
---@param options? table
---@return string
function os.tmpfile(key, options) end

---@param command string
---@param ... any
function os.run(command, ...) end

---@param command string
---@param ... any
function os.vrun(command, ...) end

---@param command string
---@param ... any
function os.exec(command, ...) end

---@param command string
---@param ... any
function os.vexec(command, ...) end

---@param program string
---@param argv? table
---@param options? XmakeProcessOptions
function os.runv(program, argv, options) end

---@param program string
---@param argv? table
---@param options? XmakeProcessOptions
function os.vrunv(program, argv, options) end

---@param program string
---@param argv? table
---@param options? XmakeProcessOptions
---@return integer
---@return string?
function os.execv(program, argv, options) end

---@param program string
---@param argv? table
---@param options? XmakeProcessOptions
---@return integer
---@return string?
function os.vexecv(program, argv, options) end

---@param command string
---@param ... any
---@return string
---@return string
function os.iorun(command, ...) end

---@param program string
---@param argv? table
---@param options? XmakeProcessOptions
---@return string
---@return string
function os.iorunv(program, argv, options) end

---@param pattern XmakePath
---@param mode? string|number
---@param options? table
---@return string[]
---@return integer
function os.match(pattern, mode, options) end

---@param pattern XmakePath
---@param options? table
---@return string[]
---@return integer
function os.dirs(pattern, options) end

---@param pattern XmakePath
---@param options? table
---@return string[]
---@return integer
function os.files(pattern, options) end

---@param pattern XmakePath
---@param options? table
---@return string[]
---@return integer
function os.filedirs(pattern, options) end

---@param path XmakePath
---@return boolean
function os.isdir(path) end

---@param path XmakePath
---@return boolean
function os.isfile(path) end

---@param path XmakePath
---@return boolean
function os.islink(path) end

---@param path XmakePath
---@return boolean
function os.isexec(path) end

---@param path XmakePath
---@return boolean
function os.exists(path) end

---@param path XmakePath
---@return boolean
function os.emptydir(path) end

---@param path string
---@return string?
function os.readlink(path) end

---@param milliseconds number
function os.sleep(milliseconds) end

---@return Version?
function os.xmakever() end

---@return string
function os.host() end

---@return string
function os.arch() end

---@return string
function os.subhost() end

---@return string
function os.subarch() end

---@return string?
function os.shell() end

---@return string?
function os.term() end

---@param ... string
---@return boolean
function os.is_host(...) end

---@param ... string
---@return boolean
function os.is_arch(...) end

---@param ... string
---@return boolean
function os.is_subhost(...) end

---@param ... string
---@return boolean
function os.is_subarch(...) end

---@return integer
function os.syserror() end

---@param code? integer
---@return string
function os.strerror(code) end

---@param callback function
function os.atexit(callback) end

---@param arguments table
---@param options? table
---@return string
function os.args(arguments, options) end

---@param command string
---@param options? table
---@return string[]
function os.argv(command, options) end

---@param path string
---@return number
function os.mtime(path) end

---@param path string
---@return number
function os.filesize(path) end

---@param message string
---@param ... any
function os.raise(message, ...) end

---@return boolean
function os.fscase() end

---@return boolean
function os.isroot() end

---@return number
function os.mclock() end

---@return number
function os.getpid() end

---@return number
function os.default_njob() end

---@param name string
---@param ... any
function os.setenv(name, ...) end

---@param name string
---@param ... any
function os.addenv(name, ...) end

---@param name string
---@param values string[]
---@param separator? string
function os.setenvp(name, values, separator) end

---@param name string
---@param values string[]
---@param separator? string
function os.addenvp(name, values, separator) end

---@return table<string,string>
function os.getenvs() end

---@param values table
---@return table
function os.setenvs(values) end

---@param values table
---@return table
function os.addenvs(values) end

---@param ... table
---@return table
function os.joinenvs(...) end

---@return string?
function os.pbpaste() end

---@param text string
function os.pbcopy(text) end

---@param key? string
---@return any
function os.cpuinfo(key) end

---@param key? string
---@return any
function os.meminfo(key) end

---@return table
function os.features() end

---@return integer
---@return integer
function os.getwinsize() end

xmake = {}

---@return string
function xmake.arch() end

---@return string
function xmake.programdir() end

---@return string
function xmake.programfile() end

---@return Version?
function xmake.version() end

---@return string?
function xmake.branch() end

---@return boolean
function xmake.luajit() end

---@return boolean
function xmake.is_embed() end

---@return boolean
function xmake.in_main_thread() end

---@return string[]
function xmake.argv() end
