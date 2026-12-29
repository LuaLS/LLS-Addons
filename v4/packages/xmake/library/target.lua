---@meta

---@class Target
local Target = {}

---@return string
function Target:name() end

---@return string
function Target:fullname() end

---@return string
function Target:type() end

---@return string?
function Target:namespace() end

---@param key string
---@param options? table
---@return any
function Target:get(key, options) end

---@param key string
---@param ... any
function Target:set(key, ...) end

---@param key string
---@param ... any
function Target:add(key, ...) end

---@param key string
---@param item? any
---@param field? string
---@return any
function Target:extraconf(key, item, field) end

---@param key string
---@param item any
---@param field string
---@param value any
function Target:extraconf_set(key, item, field, value) end

---@param key string
---@param item? any
---@return table?
function Target:sourceinfo(key, item) end

---@return string
function Target:plat() end

---@return string
function Target:arch() end

---@param ... string
---@return boolean
function Target:is_plat(...) end

---@param ... string
---@return boolean
function Target:is_arch(...) end

---@param ... string
---@return boolean
function Target:has_runtime(...) end

---@return boolean
function Target:is_arch64() end

---@return boolean
function Target:is_cross() end

---@return boolean
function Target:is_library() end

---@return boolean
function Target:is_binary() end

---@return boolean
function Target:is_headeronly() end

---@return boolean
function Target:is_moduleonly() end

---@param key string
---@return any
function Target:policy(key) end

---@return string?
function Target:license() end

---@param name string
---@return any
function Target:data(name) end

---@param name string
---@param value any
function Target:data_set(name, value) end

---@param name string
---@param value any
function Target:data_add(name, value) end

---@param name string
---@param fallback? function
---@return function?
function Target:script(name, fallback) end

---@return string
function Target:scriptdir() end

---@param ... string
---@return string
function Target:installdir(...) end

---@return string[]?
function Target:runtimes() end

---@param name string
---@return Toolchain?
function Target:toolchain(name) end

---@return Toolchain[]
function Target:toolchains() end

---@param kind string
---@return string?
---@return string?
---@return table?
function Target:tool(kind) end

---@param key string
---@return any
function Target:toolconfig(key) end

---@param sourcekind string
---@return Compiler
function Target:compiler(sourcekind) end

---@param kind string
---@param ... string
---@return boolean
function Target:has_tool(kind, ...) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cfuncs(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cxxfuncs(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_ctypes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cxxtypes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cincludes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cxxincludes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cflags(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_cxxflags(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Target:has_features(checks, options) end

---@param typename string
---@param options? table
---@return integer?
function Target:check_sizeof(typename, options) end

---@param typename string
---@param options? table
---@return integer?
function Target:check_alignof(typename, options) end

---@param options? table
---@return boolean
function Target:check_bigendian(options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Target:check_csnippets(snippets, options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Target:check_cxxsnippets(snippets, options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Target:check_msnippets(snippets, options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Target:check_mxxsnippets(snippets, options) end

---@return table
function Target:memcache() end

---@return Target
function Target:clone() end

---@param name string
---@param options? table
---@return table
---@return table
function Target:get_from_deps(name, options) end

---@param name string
---@param options? table
---@return table
---@return table
function Target:get_from_opts(name, options) end

---@param name string
---@param options? table
---@return table
---@return table
function Target:get_from_pkgs(name, options) end

---@param name string
---@param sources string|string[]
---@param options? table
---@return table
---@return table
function Target:get_from(name, sources, options) end

---@param name string
---@param ... any
function Target:del(name, ...) end

---@param name string
---@param ... any
function Target:remove(name, ...) end

---@param name string
---@param ... any
function Target:values_set(name, ...) end

---@param name string
---@param ... any
function Target:values_add(name, ...) end

---@param name string
---@param source string
---@return table?
function Target:extraconf_from(name, source) end

---@param name string
---@param sourcefile? string
---@return any
function Target:values(name, sourcefile) end

---@return table
function Target:info() end

---@param name string
function Target:name_set(name) end

---@return TargetKind
function Target:kind() end

---@return TargetKind
function Target:targetkind() end

---@return Platform
function Target:platform() end

---@return string
function Target:cachekey() end

---@return string?
---@return string?
function Target:version() end

---@return string?
function Target:soname() end

---@return string
function Target:basename() end

---@return string
function Target:filename() end

---@return string
function Target:targetdir() end

---@return string
function Target:targetfile() end

---@return string
function Target:configdir() end

---@return string
function Target:rundir() end

---@return string
function Target:prefixdir() end

---@return string
function Target:bindir() end

---@return string
function Target:libdir() end

---@return string
function Target:includedir() end

---@return string
function Target:packagedir() end

---@return Linker
function Target:linker() end

---@param objects? string[]
---@return string
function Target:linkcmd(objects) end

---@param objects? string[]
---@return string
---@return string[]
function Target:linkargv(objects) end

---@return string[]
function Target:linkflags() end

---@param name string
---@return Target?
function Target:dep(name) end

---@return table<string,Target>
function Target:deps() end

---@param options? table
---@return Target[]
function Target:orderdeps(options) end

---@return table<string,Rule>
function Target:rules() end

---@return Rule[]
function Target:orderules() end

---@param name string
---@return Rule?
function Target:rule(name) end

---@param rule Rule
function Target:rule_add(rule) end

---@param name string
---@param enabled boolean
function Target:rule_enable(name, enabled) end

---@param name string
---@return boolean
function Target:rule_is_enabled(name) end

---@return boolean
function Target:is_phony() end

---@return boolean
function Target:is_shared() end

---@return boolean
function Target:is_static() end

---@return boolean
function Target:is_object() end

---@return boolean
function Target:is_default() end

---@return boolean
function Target:is_enabled() end

---@return boolean
function Target:is_rebuilt() end

---@param name string
---@param options? table
---@return Option?
function Target:opt(name, options) end

---@param options? table
---@return table<string,Option>
function Target:opts(options) end

---@param options? table
---@return Option[]
function Target:orderopts(options) end

---@param name string
---@param options? table
---@return Package?
function Target:pkg(name, options) end

---@param options? table
---@return table<string,Package>
function Target:pkgs(options) end

---@param options? table
---@return Package[]
function Target:orderpkgs(options) end

---@return table?
function Target:pkgenvs() end

---@param name string
---@return table?
function Target:pkgconfig(name) end

---@param options? table
---@return string
function Target:objectdir(options) end

---@param options? table
---@return string
function Target:dependir(options) end

---@param options? table
---@return string
function Target:autogendir(options) end

---@param source string
---@param options? table
---@return string
function Target:autogenfile(source, options) end

---@param kind string
---@return string?
function Target:artifactfile(kind) end

---@return string?
function Target:linkname() end

---@return string?
function Target:symbolfile() end

---@param source string
---@return Rule[]
function Target:filerules(source) end

---@param source string
---@param options? table
---@return table?
function Target:fileconfig(source, options) end

---@param source string
---@param config table
---@param options? table
function Target:fileconfig_set(source, config, options) end

---@param source string
---@param config table
---@param options? table
function Target:fileconfig_add(source, config, options) end

---@return string[]
---@return boolean
function Target:sourcefiles() end

---@param source string
---@return string
function Target:objectfile(source) end

---@return string[]
function Target:objectfiles() end

---@return string[]
function Target:dependfiles() end

---@return string[]
function Target:sourcekinds() end

---@param outputdir? string
---@param options? table
---@return string[]
---@return string[]
---@return table
function Target:headerfiles(outputdir, options) end

---@param outputdir? string
---@param options? table
---@return string[]
---@return string[]
---@return table
function Target:installfiles(outputdir, options) end

---@param outputdir? string
---@return string[]
---@return string[]
---@return table
function Target:configfiles(outputdir) end

---@param outputdir? string
---@return string[]
---@return string[]
---@return table
function Target:extrafiles(outputdir) end

---@param objectfile? string
---@return string
function Target:dependfile(objectfile) end

---@param source string
---@return string?
function Target:sourcekind_of(source) end

---@return integer
function Target:sourcecount() end

---@return table<string,XmakeSourceBatch>
---@return boolean
function Target:sourcebatches() end

---@param language string
---@return string?
function Target:pcheaderfile(language) end

---@param language string
---@return string?
function Target:pcoutputfile(language) end

---@param language string
---@param header string
function Target:pcheaderfile_set(language, header) end

---@param ... string
---@return boolean
function Target:has_sourcekind(...) end
