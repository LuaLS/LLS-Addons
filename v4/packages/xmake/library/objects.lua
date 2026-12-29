---@meta

---@class Rule
local Rule = {}

---@return Rule
function Rule:clone() end

---@param key string
---@return any
function Rule:get(key) end

---@param name string
---@param ... any
function Rule:set(name, ...) end

---@param name string
---@param ... any
function Rule:add(name, ...) end

---@param name string
---@param item? any
---@param key? string
---@return any
function Rule:extraconf(name, item, key) end

---@param name string
---@param item any
---@param key string
---@param value any
function Rule:extraconf_set(name, item, key, value) end

---@return string
function Rule:name() end

---@return string
function Rule:fullname() end

---@return string
function Rule:kind() end

---@param name string
function Rule:name_set(name) end

---@return string?
function Rule:namespace() end

---@param name string
---@return Rule?
function Rule:dep(name) end

---@return table<string,Rule>
function Rule:deps() end

---@return Rule[]
function Rule:orderdeps() end

---@param name string
---@return function?
function Rule:script(name) end

---@class Option
local Option = {}

function Option:check() end

function Option:clear() end

---@return any
function Option:value() end

---@param value any
function Option:set_value(value) end

---@return boolean
function Option:enabled() end

---@return boolean
function Option:showmenu() end

---@param enabled boolean
---@param options? table
function Option:enable(enabled, options) end

---@return table
function Option:info() end

---@return string
function Option:name() end

---@return string
function Option:type() end

---@return string
function Option:fullname() end

---@return string
function Option:cachekey() end

---@return string?
function Option:namespace() end

---@return string?
function Option:description() end

---@param key string
---@return any
function Option:get(key) end

---@param name string
---@param ... any
function Option:set(name, ...) end

---@param name string
---@param ... any
function Option:add(name, ...) end

---@param name string
---@param ... any
function Option:del(name, ...) end

---@param name string
---@param ... any
function Option:remove(name, ...) end

---@param name string
---@param item? any
---@param key? string
---@return any
function Option:extraconf(name, item, key) end

---@param name string
---@param item? any
---@return table?
function Option:sourceinfo(name, item) end

---@param name string
---@return Option?
function Option:dep(name) end

---@return table<string,Option>
function Option:deps() end

---@return Option[]
function Option:orderdeps() end

---@param name string
---@return function?
function Option:script(name) end

---@class Toolchain
local Toolchain = {}

---@return string
function Toolchain:name() end

---@return string
function Toolchain:fullname() end

---@return string
function Toolchain:plat() end

---@return string
function Toolchain:arch() end

---@return string
function Toolchain:kind() end

---@return string
function Toolchain:cachekey() end

---@return string?
function Toolchain:namespace() end

---@return string?
function Toolchain:cross() end

---@return string?
function Toolchain:bindir() end

---@return string?
function Toolchain:sdkdir() end

---@return table
function Toolchain:memcache() end

---@return table
function Toolchain:info() end

---@return table
function Toolchain:formats() end

---@return table
function Toolchain:runenvs() end

---@return table
function Toolchain:packages() end

---@param value string
function Toolchain:plat_set(value) end

---@param value string
function Toolchain:arch_set(value) end

---@param ... string
---@return boolean
function Toolchain:is_plat(...) end

---@param ... string
---@return boolean
function Toolchain:is_arch(...) end

---@return boolean
function Toolchain:is_cross() end

---@return boolean
function Toolchain:is_cross_toolchain() end

---@return boolean
function Toolchain:is_standalone() end

---@return boolean
function Toolchain:is_global() end

---@return boolean
function Toolchain:is_builtin() end

---@param key string
---@return any
function Toolchain:get(key) end

---@param key string
---@return any
function Toolchain:config(key) end

---@param key string
---@param ... any
function Toolchain:set(key, ...) end

---@param key string
---@param ... any
function Toolchain:add(key, ...) end

---@param key string
---@param value any
function Toolchain:config_set(key, value) end

---@param kind string
---@return string?
---@return string?
---@return table?
function Toolchain:tool(kind) end

---@param name string
---@return function?
function Toolchain:script(name) end

---@return boolean
function Toolchain:check() end

function Toolchain:load() end

function Toolchain:configs_save() end

---@class Platform
local Platform = {}

---@return string
function Platform:name() end

---@return string
function Platform:arch() end

---@return string
function Platform:os() end

---@param arch string
function Platform:arch_set(arch) end

---@param ... string
---@return boolean
function Platform:is_host(...) end

---@param key string
---@return any
function Platform:get(key) end

---@param key string
---@return any
function Platform:toolconfig(key) end

---@param key string
---@return any
function Platform:data(key) end

---@param key string
---@param ... any
function Platform:set(key, ...) end

---@param key string
---@param ... any
function Platform:add(key, ...) end

---@param key string
---@param value any
function Platform:data_set(key, value) end

---@param key string
---@param value any
function Platform:data_add(key, value) end

---@return table
function Platform:menu() end

---@return table
function Platform:formats() end

---@return table
function Platform:runenvs() end

---@return string[]
function Platform:hosts() end

---@return string[]
function Platform:archs() end

---@return Toolchain[]
function Platform:toolchains() end

---@param kind string
---@return string?
---@return string?
---@return table?
function Platform:tool(kind) end

---@param name string
---@return function?
function Platform:script(name) end

---@return boolean
function Platform:check() end

---@class XmakeTool
---@field name string
---@field program string
---@field version? string

---@class XmakeBuilder
local XmakeBuilder = {}

---@return Target?
function XmakeBuilder:target() end

---@return string
function XmakeBuilder:name() end

---@return string
function XmakeBuilder:kind() end

---@return string
function XmakeBuilder:program() end

---@return Toolchain?
function XmakeBuilder:toolchain() end

---@return table?
function XmakeBuilder:runenvs() end

---@param key string
---@return any
function XmakeBuilder:get(key) end

---@param flags string|string[]
---@param kind? string
---@param options? table
---@return boolean
function XmakeBuilder:has_flags(flags, kind, options) end

---@param name string
---@param values table
---@param options? table
---@return string[]
function XmakeBuilder:map_flags(name, values, options) end

---@class Compiler: XmakeBuilder
local Compiler = {}

---@param sources string|string[]
---@param output string
---@param options? table
---@return boolean
---@return string?
function Compiler:build(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return boolean
---@return string?
function Compiler:compile(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
---@return string[]
function Compiler:buildargv(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
---@return string[]
function Compiler:compargv(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
function Compiler:buildcmd(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
function Compiler:compcmd(sources, output, options) end

---@param options? table
---@return string[]
function Compiler:compflags(options) end

---@class Linker: XmakeBuilder
local Linker = {}

---@param objects string[]
---@param output string
---@param options? table
---@return boolean
---@return string?
function Linker:link(objects, output, options) end

---@param objects string[]
---@param output string
---@param options? table
---@return string
---@return string[]
function Linker:linkargv(objects, output, options) end

---@param objects string[]
---@param output string
---@param options? table
---@return string
function Linker:linkcmd(objects, output, options) end

---@param options? table
---@return string[]
function Linker:linkflags(options) end

---@class BatchCommands
local BatchCommands = {}

---@return boolean
function BatchCommands:empty() end

---@return table[]
function BatchCommands:cmds() end

---@param program string
---@param argv? table
---@param options? table
function BatchCommands:runv(program, argv, options) end

---@param program string
---@param argv? table
---@param options? table
function BatchCommands:vrunv(program, argv, options) end

---@param program string
---@param argv? table
---@param options? table
function BatchCommands:execv(program, argv, options) end

---@param program string
---@param argv? table
---@param options? table
function BatchCommands:vexecv(program, argv, options) end

---@param script string
---@param argv? table
---@param options? table
function BatchCommands:lua(script, argv, options) end

---@param script string
---@param argv? table
---@param options? table
function BatchCommands:vlua(script, argv, options) end

---@param callback function
---@param argv? table
---@param options? table
function BatchCommands:call(callback, argv, options) end

---@param files string|string[]
---@param output string
---@param options? table
function BatchCommands:compile(files, output, options) end

---@param argv table
---@param options? table
function BatchCommands:compilev(argv, options) end

---@param objects string[]
---@param output string
---@param options? table
function BatchCommands:link(objects, output, options) end

---@param directory XmakePath
function BatchCommands:mkdir(directory) end

---@param path XmakePath
---@param options? table
function BatchCommands:rmdir(path, options) end

---@param path XmakePath
---@param options? table
function BatchCommands:rm(path, options) end

---@param path XmakePath
---@param options? table
function BatchCommands:cd(path, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function BatchCommands:cp(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function BatchCommands:mv(source, destination, options) end

---@param source XmakePath
---@param destination XmakePath
---@param options? table
function BatchCommands:ln(source, destination, options) end

---@param format string
---@param ... any
function BatchCommands:show(format, ...) end

---@param progress number
---@param format string
---@param ... any
function BatchCommands:show_progress(progress, format, ...) end

---@param file string
---@param options? table
function BatchCommands:clean_rpath(file, options) end

---@param file string
---@param path string
---@param options? table
function BatchCommands:insert_rpath(file, path, options) end

---@param file string
---@param path string
---@param options? table
function BatchCommands:remove_rpath(file, path, options) end

---@param file string
---@param old string
---@param new string
---@param options? table
function BatchCommands:change_rpath(file, old, new, options) end

---@param kind string
---@param command string
function BatchCommands:rawcmd(kind, command) end

---@return table
function BatchCommands:depinfo() end

---@param ... string|table
function BatchCommands:add_depfiles(...) end

---@param ... any
function BatchCommands:add_depvalues(...) end

---@param modified number
function BatchCommands:set_depmtime(modified) end

---@param path string
function BatchCommands:set_depcache(path) end

---@param options? table
function BatchCommands:runcmds(options) end
