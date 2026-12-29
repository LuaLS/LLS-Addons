---@meta

---@class XmakeProject
project = {}

---@param name string
---@return any
function project.get(name) end

---@param key string
---@param item? any
---@param field? string
---@return any
function project.extraconf(key, item, field) end

---@param name string
---@param options? table
---@return Rule?
function project.rule(name, options) end

---@return table<string,Rule>
function project.rules() end

---@param name string
---@param options? table
---@return Toolchain?
function project.toolchain(name, options) end

---@return table<string,Toolchain>
function project.toolchains() end

---@param name string
---@param options? table
---@return Target?
function project.target(name, options) end

---@param target Target
function project.target_add(target) end

---@return table<string,Target>
function project.targets() end

---@return Target[]
function project.ordertargets() end

---@param name string
---@param options? table
---@return Option?
function project.option(name, options) end

---@return table<string,Option>
function project.options() end

---@return string
function project.rootfile() end

---@return string
function project.directory() end

---@return string?
function project.name() end

---@return string?
function project.version() end

---@return string[]
function project.allfiles() end

---@return string[]
function project.rcfiles() end

---@return string[]
function project.modes() end

---@return string[]
function project.allowed_modes() end

---@return string[]
function project.allowed_plats() end

---@param platform string
---@return string?
function project.default_arch(platform) end

---@param platform? string
---@return string[]
function project.allowed_archs(platform) end

---@return table?
function project.mtimes() end

---@return table?
function project.requires_str() end

---@return table?
function project.requireconfs_str() end

---@return table?
function project.requireslock() end

---@return table?
function project.apis() end

---@return table?
function project.namespaces() end

---@return number?
function project.requireslock_version() end

---@param name string
---@return Package?
function project.required_package(name) end

---@return table<string,Package>
function project.required_packages() end

---@param name string
---@return any
function project.policy(name) end

---@param name string
---@param value any
function project.policy_set(name, value) end

---@param options? table
---@return string
function project.tmpdir(options) end

---@param key? string|table
---@return string
function project.tmpfile(key) end

---@return boolean
function project.is_loaded() end

function project.check_options() end

function project.unlock() end

---@param options? table
function project.load_targets(options) end

---@return XmakeFileLock
function project.filelock() end

---@param options? table
---@return boolean
function project.lock(options) end

---@param options? table
---@return boolean
function project.trylock(options) end

---@param directory string
---@param file? string
function project.chdir(directory, file) end

---@param name string
---@return table?
function project.scope(name) end

---@class XmakeConfig
config = {}

---@param name string
---@return any
function config.get(name) end

---@param name string
---@return any
function config.read(name) end

---@param name string
---@param value any
---@param options? table
function config.set(name, value, options) end

---@return string
function config.plat() end

---@return string
function config.arch() end

---@return string
function config.mode() end

---@return string
function config.host() end

---@return string
function config.directory() end

---@return string
function config.filepath() end

---@param options? table
---@return string
function config.builddir(options) end

---@param options? table
---@return string
function config.buildir(options) end

---@param name string
---@return boolean
function config.readonly(name) end

---@param file? string
---@param options? table
function config.load(file, options) end

---@param file? string
---@param options? table
function config.save(file, options) end

function config.clear() end

function config.dump() end

---@class XmakeSemver
semver = {}

---@param text string
---@return Version
function semver.new(text) end

---@param text string
---@return Version?
---@return string?
function semver.try_parse(text) end

---@param text string
---@param start? integer
---@param pattern? string|string[]
---@return Version?
function semver.match(text, start, pattern) end

---@param first string
---@param second string
---@return integer
function semver.compare(first, second) end

---@param version string
---@param range string
---@return boolean
function semver.satisfies(version, range) end

---@param range string
---@param versions string[]
---@param tags? string[]
---@param branches? string[]
---@return string
---@return string
function semver.select(range, versions, tags, branches) end

---@param text string
---@return boolean
function semver.is_valid(text) end

---@param text string
---@return boolean
function semver.is_valid_range(text) end

---@class XmakeJson
json = {}

---@param value any
---@param options? table
---@return string
function json.encode(value, options) end

---@param text string
---@param options? table
---@return any
function json.decode(text, options) end

---@param file string
---@param options? table
---@return any
function json.loadfile(file, options) end

---@param file string
---@param value any
---@param options? table
---@return boolean
function json.savefile(file, value, options) end

---@param value table
---@return table
function json.mark_as_array(value) end

---@param value table
---@return boolean
function json.is_marked_as_array(value) end

---@class XmakeCompilerModule
compiler = {}

---@param sourcekind string
---@param options? table
---@return Compiler
function compiler.load(sourcekind, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
function compiler.compcmd(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
function compiler.buildcmd(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
---@return string[]
function compiler.compargv(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
---@return string
---@return string[]
function compiler.buildargv(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
function compiler.compile(sources, output, options) end

---@param sources string|string[]
---@param output string
---@param options? table
function compiler.build(sources, output, options) end

---@param sources string|string[]
---@param options? table
---@return string[]
function compiler.compflags(sources, options) end

---@param langkind string
---@param options? table
---@return string
function compiler.name(langkind, options) end

---@param langkind string
---@param options? table
---@return table
function compiler.features(langkind, options) end

---@param features string|string[]
---@param options? table
---@return boolean
function compiler.has_features(features, options) end

---@param langkind string
---@param flags string|string[]
---@param options? table
---@return boolean
function compiler.has_flags(langkind, flags, options) end

---@param langkind string
---@param name string
---@param values table
---@param options? table
---@return string[]
function compiler.map_flags(langkind, name, values, options) end

---@class XmakeLinkerModule
linker = {}

---@param kind TargetKind
---@param sources string[]
---@param options? table
---@return Linker
function linker.load(kind, sources, options) end

---@param kind TargetKind
---@param sources string[]
---@param objects string[]
---@param output string
---@param options? table
---@return string
function linker.linkcmd(kind, sources, objects, output, options) end

---@param kind TargetKind
---@param sources string[]
---@param objects string[]
---@param output string
---@param options? table
---@return string
---@return string[]
function linker.linkargv(kind, sources, objects, output, options) end

---@param kind TargetKind
---@param sources string[]
---@param options? table
---@return string[]
function linker.linkflags(kind, sources, options) end

---@param kind TargetKind
---@param sources string[]
---@param objects string[]
---@param output string
---@param options? table
function linker.link(kind, sources, objects, output, options) end

---@param kind TargetKind
---@param sources string[]
---@param flags string|string[]
---@param options? table
---@return boolean
function linker.has_flags(kind, sources, flags, options) end

---@param kind TargetKind
---@param sources string[]
---@param name string
---@param values table
---@param options? table
---@return string[]
function linker.map_flags(kind, sources, name, values, options) end
