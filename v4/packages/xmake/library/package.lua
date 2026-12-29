---@meta

---@class Package
local Package = {}

---@return string
function Package:name() end

---@return string
function Package:fullname() end

---@return string
function Package:type() end

---@return string?
function Package:namespace() end

---@param key string
---@return any
function Package:get(key) end

---@param key string
---@param ... any
function Package:set(key, ...) end

---@param key string
---@param ... any
function Package:add(key, ...) end

---@param key string
---@param item? any
---@param field? string
---@return any
function Package:extraconf(key, item, field) end

---@param key string
---@param item any
---@param field string
---@param value any
function Package:extraconf_set(key, item, field, value) end

---@param key string
---@param item? any
---@return table?
function Package:sourceinfo(key, item) end

---@return string
function Package:plat() end

---@return string
function Package:arch() end

---@param ... string
---@return boolean
function Package:is_plat(...) end

---@param ... string
---@return boolean
function Package:is_arch(...) end

---@param ... string
---@return boolean
function Package:has_runtime(...) end

---@return boolean
function Package:is_arch64() end

---@return boolean
function Package:is_cross() end

---@return boolean
function Package:is_library() end

---@return boolean
function Package:is_binary() end

---@return boolean
function Package:is_headeronly() end

---@return boolean
function Package:is_moduleonly() end

---@param key string
---@return any
function Package:policy(key) end

---@return string?
function Package:license() end

---@param name string
---@return any
function Package:data(name) end

---@param name string
---@param value any
function Package:data_set(name, value) end

---@param name string
---@param value any
function Package:data_add(name, value) end

---@param name string
---@param fallback? function
---@return function?
function Package:script(name, fallback) end

---@return string
function Package:scriptdir() end

---@param ... string
---@return string
function Package:installdir(...) end

---@return string[]?
function Package:runtimes() end

---@param name string
---@return Toolchain?
function Package:toolchain(name) end

---@return Toolchain[]
function Package:toolchains() end

---@param kind string
---@return string?
---@return string?
---@return table?
function Package:tool(kind) end

---@param key string
---@return any
function Package:toolconfig(key) end

---@param sourcekind string
---@return Compiler
function Package:compiler(sourcekind) end

---@param kind string
---@param ... string
---@return boolean
function Package:has_tool(kind, ...) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cfuncs(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cxxfuncs(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_ctypes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cxxtypes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cincludes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cxxincludes(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cflags(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_cxxflags(checks, options) end

---@param checks string|string[]
---@param options? table
---@return boolean
function Package:has_features(checks, options) end

---@param typename string
---@param options? table
---@return integer?
function Package:check_sizeof(typename, options) end

---@param typename string
---@param options? table
---@return integer?
function Package:check_alignof(typename, options) end

---@param options? table
---@return boolean
function Package:check_bigendian(options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Package:check_csnippets(snippets, options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Package:check_cxxsnippets(snippets, options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Package:check_msnippets(snippets, options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Package:check_mxxsnippets(snippets, options) end

---@return table
function Package:memcache() end

---@return string
function Package:displayname() end

---@return string
function Package:targetos() end

---@return string
function Package:targetarch() end

---@return string
function Package:mode() end

---@return string
function Package:kind() end

---@param value string
function Package:displayname_set(value) end

---@param value string
function Package:plat_set(value) end

---@param value string
function Package:arch_set(value) end

---@return Package?
function Package:base() end

---@return string?
function Package:description() end

---@return string?
function Package:alias() end

---@return string?
function Package:branch() end

---@return string?
function Package:tag() end

---@return string?
function Package:commit() end

---@return string?
function Package:gitref() end

---@return string?
function Package:label() end

---@return string?
function Package:group() end

---@return string?
function Package:originfile() end

---@return table?
function Package:repo() end

---@param ... string
---@return boolean
function Package:is_targetos(...) end

---@param ... string
---@return boolean
function Package:is_targetarch(...) end

---@return string[]?
function Package:extsources() end

---@return string[]?
function Package:urls() end

---@param urls string[]
function Package:urls_set(urls) end

---@param url string
---@return string?
function Package:url_alias(url) end

---@param url string
---@return string?
function Package:url_version(url) end

---@param url string
---@return table?
function Package:url_excludes(url) end

---@param url string
---@return table?
function Package:url_includes(url) end

---@param url string
---@return table?
function Package:url_http_headers(url) end

---@param info table
function Package:use_precompiled_artifacts(info) end

---@return boolean
function Package:is_built() end

---@return boolean
function Package:is_precompiled() end

---@return boolean
function Package:is_toolchain() end

---@return boolean
function Package:is_addon() end

---@return boolean
function Package:is_plugin() end

---@return boolean
function Package:is_template() end

---@return boolean
function Package:is_toplevel() end

---@return boolean
function Package:is_system() end

---@return boolean
function Package:is_thirdparty() end

---@return boolean
function Package:is_fetchonly() end

---@return boolean
function Package:is_optional() end

---@return boolean
function Package:is_private() end

---@return boolean
function Package:is_verify() end

---@return boolean
function Package:is_debug() end

---@return boolean
function Package:has_source() end

---@return boolean
function Package:is_supported() end

---@return boolean
function Package:is_parallelize() end

---@return boolean
function Package:is_source_embed() end

---@return boolean
function Package:is_binary_embed() end

---@return boolean
function Package:is_local() end

---@return boolean
function Package:debug() end

---@return boolean
function Package:is_host() end

---@return boolean
function Package:use_external_includes() end

---@return boolean
function Package:exists() end

---@param name string
---@return Package?
function Package:dep(name) end

---@return table<string,Package>
function Package:deps() end

---@return Package[]
function Package:orderdeps() end

---@return Package[]
function Package:plaindeps() end

---@param name string
---@param options? table
---@return Package?
function Package:librarydep(name, options) end

---@param options? table
---@return table
function Package:librarydeps(options) end

---@param name? string
---@return table
function Package:parents(name) end

---@param ... Package
function Package:parents_add(...) end

---@param alias? string
---@return string?
function Package:sourcehash(alias) end

---@param alias? string
---@return string?
function Package:revision(alias) end

---@return table
function Package:filelock() end

---@param options? table
function Package:lock(options) end

function Package:unlock() end

function Package:manifest_save() end

function Package:envs_enter() end

---@return string
function Package:sourcedir() end

---@return string
function Package:builddir() end

---@return string
function Package:buildir() end

---@return string
function Package:cachedir() end

---@return string
function Package:rulesdir() end

---@return string
function Package:manifest_file() end

---@return string
function Package:buildhash() end

---@return table?
function Package:references() end

---@return table?
function Package:manifest_load() end

---@param name string
function Package:mark_as_pathenv(name) end

---@return table
function Package:envs() end

---@param name string
---@return any
function Package:getenv(name) end

---@param name string
---@return any
function Package:build_getenv(name) end

---@param name string
---@param ... any
function Package:setenv(name, ...) end

---@param name string
---@param ... any
function Package:addenv(name, ...) end

---@param name string
---@param ... any
function Package:build_setenv(name, ...) end

---@param name string
---@param ... any
function Package:build_addenv(name, ...) end

---@param lazy? boolean
---@return table
function Package:build_envs(lazy) end

---@param kind string
---@param sourcekinds string[]
---@return Linker
function Package:linker(kind, sourcekinds) end

---@param file string
function Package:originfile_set(file) end

---@return table?
function Package:versions() end

---@return Version?
function Package:version() end

---@return string?
function Package:version_str() end

---@param version string
---@param source? string
function Package:version_set(version, source) end

---@return table
function Package:requireinfo() end

---@return table
function Package:configs() end

---@param info table
function Package:requireinfo_set(info) end

---@param name string
---@return any
function Package:config(name) end

---@param name string
---@param value any
function Package:config_set(name, value) end

---@param name string
---@param options? table
---@return XmakeTool?
function Package:find_tool(name, options) end

---@param name string
---@param options? table
---@return table?
function Package:find_package(name, options) end

---@param options? table
---@return table?
function Package:fetch(options) end

---@return table?
function Package:fetch_librarydeps() end

---@return table?
function Package:patches() end

---@return table?
function Package:resources() end

---@return table?
function Package:components() end

---@return table?
function Package:components_deps() end

---@return table?
function Package:components_default() end

---@return table?
function Package:components_orderlist() end

---@return table?
function Package:schemes() end

---@return table?
function Package:schemes_orderlist() end

---@param name string
---@return table?
function Package:resource(name) end

---@param name string
---@return table?
function Package:component(name) end

---@param name string
---@return table?
function Package:scheme(name) end

---@param name string
---@return string?
function Package:resourcefile(name) end

---@param name string
---@return string?
function Package:resourcedir(name) end

---@return table
function Package:current_scheme() end

---@param scheme table
function Package:current_scheme_set(scheme) end

---@param scheme table
function Package:prepare_install_scheme(scheme) end

---@param options? table
---@return boolean
function Package:has_addon(options) end

---@param snippets string|table
---@param options? table
---@return boolean
---@return any
function Package:check_fcsnippets(snippets, options) end

---@param names string|string[]
---@param options? table
---@return boolean
function Package:check_importfiles(names, options) end

---@class Version
local Version = {}

---@param field string
---@return any
function Version:get(field) end

---@return integer
function Version:major() end

---@return integer
function Version:minor() end

---@return integer
function Version:patch() end

---@return table?
function Version:build() end

---@return table?
function Version:prerelease() end

---@return string
function Version:rawstr() end

---@return string
function Version:shortstr() end

---@param range string
---@return boolean
function Version:satisfies(range) end

---@param minimum string|Version
---@param maximum string|Version
---@return boolean
function Version:at(minimum, maximum) end

---@param first integer
---@param last? integer
---@return string
function Version:sub(first, last) end

---@param pattern string
---@param replacement string|function|table
---@param limit? integer
---@return string
---@return integer
function Version:gsub(pattern, replacement, limit) end

---@param delimiter string
---@param options? table
---@return string[]
function Version:split(delimiter, options) end

---@param text string
---@return boolean
function Version:startswith(text) end

---@param text string
---@return boolean
function Version:endswith(text) end

---@param other Version|string
---@return boolean
function Version:eq(other) end

---@param other Version|string
---@return boolean
function Version:lt(other) end

---@param other Version|string
---@return boolean
function Version:le(other) end

---@param other Version|string
---@return boolean
function Version:gt(other) end

---@param other Version|string
---@return boolean
function Version:ge(other) end
