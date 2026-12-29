---@meta

---@alias TargetKind 'binary'|'static'|'shared'|'object'|'phony'|'headeronly'|'moduleonly'
---@alias XmakeValue string|number|boolean|table
---@alias XmakePath string|Path

---@class XmakeSettings
---@field public? boolean
---@field private? boolean
---@field interface? boolean
---@field force? boolean
---@field expand? boolean
---@field inherit? boolean
---@field always_added? boolean
---@field rules? string|string[]
---@field rootdir? string
---@field prefixdir? string
---@field [string] any

---@param value string
function set_project(value) end

---@param value string
function set_xmakever(value) end

---@param value string
function set_defaultmode(value) end

---@param value string
function set_defaultplat(value) end

---@param value string
function set_plat(value) end

---@param value string
function set_arch(value) end

---@param value string
function set_group(value) end

---@param value string
function set_license(value) end

---@param value string
function set_filename(value) end

---@param value string
function set_basename(value) end

---@param value string
function set_extension(value) end

---@param value string
function set_prefixname(value) end

---@param value string
function set_suffixname(value) end

---@param value string
function set_strip(value) end

---@param value string
function set_optimize(value) end

---@param value string
function set_category(value) end

---@param value string
function set_homepage(value) end

---@param value string
function set_base(value) end

---@param value string
function set_cross(value) end

---@param value string
function set_os(value) end

---@param value string
function set_bindir(value) end

---@param value string
function set_sdkdir(value) end

---@param value string
function set_sourcedir(value) end

---@param value string
function set_cachedir(value) end

---@param kind TargetKind|string
function set_kind(kind) end

---@param version string
---@param options? table
function set_version(version, options) end

---@param enabled boolean
function set_enabled(enabled) end

---@param enabled boolean
function set_showmenu(enabled) end

---@param enabled boolean
function set_parallelize(enabled) end

---@param value XmakeValue
function set_default(value) end

---@param menu table
function set_menu(menu) end

---@param name string
---@param value XmakeValue
---@param options? table
function set_config(name, value, options) end

---@param name string
---@param value XmakeValue
---@param options? table
function set_configvar(name, value, options) end

---@param name string
---@param value XmakeValue
function set_policy(name, value) end

---@param name string
---@param ... XmakeValue
function set_values(name, ...) end

---@param name string
---@param ... XmakeValue
function add_values(name, ...) end

---@param name string
---@param ... XmakeValue
function set_runenv(name, ...) end

---@param name string
---@param ... XmakeValue
function add_runenvs(name, ...) end

---@param name string
---@param ... XmakeValue
function set_toolset(name, ...) end

---@param name string
---@param ... XmakeValue
function add_toolset(name, ...) end

---@param directory XmakePath
function set_targetdir(directory) end

---@param directory XmakePath
function set_objectdir(directory) end

---@param directory XmakePath
function set_dependir(directory) end

---@param directory XmakePath
function set_autogendir(directory) end

---@param directory XmakePath
function set_configdir(directory) end

---@param directory XmakePath
function set_installdir(directory) end

---@param directory XmakePath
function set_rundir(directory) end

---@param directory XmakePath
function set_prefixdir(directory) end

---@param directory XmakePath
function set_pcheader(directory) end

---@param directory XmakePath
function set_pcxxheader(directory) end

---@param ... string|table
function set_description(...) end

---@param ... string|table
function set_allowedmodes(...) end

---@param ... string|table
function set_allowedplats(...) end

---@param ... string|table
function set_allowedarchs(...) end

---@param ... string|table
function set_defaultarchs(...) end

---@param ... string|table
function set_hosts(...) end

---@param ... string|table
function set_archs(...) end

---@param ... string|table
function set_formats(...) end

---@param ... string|table
function set_extensions(...) end

---@param ... string|table
function set_sourcekinds(...) end

---@param ... string|table
function set_urls(...) end

---@param ... string|table
function set_installtips(...) end

---@param ... string|table
function set_rules(...) end

---@param ... string|table
function set_options(...) end

---@param ... string|table
function set_symbols(...) end

---@param ... string|table
function set_warnings(...) end

---@param ... string|table
function set_fpmodels(...) end

---@param ... string|table
function set_runtimes(...) end

---@param ... string|table
function set_languages(...) end

---@param ... string|table
function set_toolchains(...) end

---@param ... string|table
function set_runargs(...) end

---@param ... string|table
function set_exceptions(...) end

---@param ... string|table
function set_encodings(...) end

---@param first string|table
---@param ... string|table
function add_requires(first, ...) end

---@param first string|table
---@param ... string|table
function add_requireconfs(first, ...) end

---@param first string|table
---@param ... string|table
function add_repositories(first, ...) end

---@param first string|table
---@param ... string|table
function add_addons(first, ...) end

---@param first string|table
---@param ... string|table
function add_deps(first, ...) end

---@param first string|table
---@param ... string|table
function add_rules(first, ...) end

---@param first string|table
---@param ... string|table
function add_options(first, ...) end

---@param first string|table
---@param ... string|table
function add_packages(first, ...) end

---@param first string|table
---@param ... string|table
function add_imports(first, ...) end

---@param first string|table
---@param ... string|table
function add_languages(first, ...) end

---@param first string|table
---@param ... string|table
function add_vectorexts(first, ...) end

---@param first string|table
---@param ... string|table
function add_toolchains(first, ...) end

---@param first string|table
---@param ... string|table
function add_tests(first, ...) end

---@param first string|table
---@param ... string|table
function add_orders(first, ...) end

---@param first string|table
---@param ... string|table
function add_features(first, ...) end

---@param first string|table
---@param ... string|table
function add_urls(first, ...) end

---@param first string|table
---@param ... string|table
function add_extsources(first, ...) end

---@param first string|table
---@param ... string|table
function add_components(first, ...) end

---@param first string|table
---@param ... string|table
function add_schemes(first, ...) end

---@param name string
---@param ... string|table
function add_filegroups(name, ...) end

---@param name string
---@param options table
function add_configs(name, options) end

---@param version string
---@param checksum string
function add_versions(version, checksum) end

---@param version string
---@param path string
---@param checksum? string
function add_patches(version, path, checksum) end

---@param version string
---@param name string
---@param url string
---@param checksum? string
function add_resources(version, name, url, checksum) end

---@param first string|table
---@param ... string|table
function add_versionfiles(first, ...) end

---@param first string|table
---@param ... string|table
function add_packagedirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_moduledirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_plugindirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_platformdirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_toolchaindirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_bindirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_files(first, ...) end

---@param first string|table
---@param ... string|table
function add_cleanfiles(first, ...) end

---@param first string|table
---@param ... string|table
function add_configfiles(first, ...) end

---@param first string|table
---@param ... string|table
function add_installfiles(first, ...) end

---@param first string|table
---@param ... string|table
function add_extrafiles(first, ...) end

---@param first string|table
---@param ... string|table
function add_headerfiles(first, ...) end

---@param first string|table
---@param ... string|table
function del_files(first, ...) end

---@param first string|table
---@param ... string|table
function remove_files(first, ...) end

---@param first string|table
---@param ... string|table
function remove_headerfiles(first, ...) end

---@param first string|table
---@param ... string|table
function remove_configfiles(first, ...) end

---@param first string|table
---@param ... string|table
function remove_installfiles(first, ...) end

---@param first string|table
---@param ... string|table
function remove_extrafiles(first, ...) end

---@param first string|table
---@param ... string|table
function includes(first, ...) end

---@param first string|table
---@param ... string|table
function add_subdirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_subfiles(first, ...) end

---@param ... string|table
---@return boolean?
function is_os(...) end

---@param ... string|table
---@return boolean?
function is_kind(...) end

---@param ... string
---@return boolean
function is_arch(...) end

---@param ... string
---@return boolean
function is_mode(...) end

---@param ... string
---@return boolean
function is_plat(...) end

---@param ... string
---@return boolean
function is_host(...) end

---@param ... string
---@return boolean
function is_subhost(...) end

---@param ... string
---@return boolean
function has_config(...) end

---@param ... string
---@return boolean
function has_package(...) end

---@return boolean
function is_cross() end

---@param name string
---@return any
function get_config(name) end

---@param name string
---@param ... XmakeValue
---@return boolean
function is_config(name, ...) end
