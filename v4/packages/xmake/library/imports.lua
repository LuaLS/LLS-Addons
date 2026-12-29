---@meta

---@class XmakeTools_autoconf
autoconf = {}

---@param pkg Package
---@param options? table
---@return table
function autoconf.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function autoconf.configure(pkg, configs, options) end

---@param pkg Package
---@param argv? table
---@param options? table
function autoconf.make(pkg, argv, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function autoconf.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function autoconf.install(pkg, configs, options) end

---@class XmakeTools_bazel
bazel = {}

---@param pkg Package
---@param options? table
---@return table
function bazel.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function bazel.build(pkg, configs, options) end

---@class XmakeTools_cmake
cmake = {}

---@param pkg Package
---@param options? table
---@return table
function cmake.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function cmake.configure(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function cmake.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function cmake.install(pkg, configs, options) end

---@class XmakeTools_gn
gn = {}

---@param pkg Package
---@param options? table
---@return table
function gn.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function gn.generate(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function gn.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function gn.install(pkg, configs, options) end

---@class XmakeTools_jom
jom = {}

---@param pkg Package
---@param options? table
---@return table
function jom.buildenvs(pkg, options) end

---@param pkg Package
---@param argv? table
---@param options? table
function jom.make(pkg, argv, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function jom.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function jom.install(pkg, configs, options) end

---@class XmakeTools_make
make = {}

---@param pkg Package
---@param options? table
---@return table
function make.buildenvs(pkg, options) end

---@param pkg Package
---@param argv? table
---@param options? table
function make.make(pkg, argv, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function make.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function make.install(pkg, configs, options) end

---@class XmakeTools_meson
meson = {}

---@param pkg Package
---@param options? table
---@return table
function meson.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function meson.generate(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function meson.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function meson.install(pkg, configs, options) end

---@class XmakeTools_msbuild
msbuild = {}

---@param pkg Package
---@param options? table
---@return table
function msbuild.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function msbuild.build(pkg, configs, options) end

---@class XmakeTools_ninja
ninja = {}

---@param pkg Package
---@param configs? table
---@param options? table
function ninja.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function ninja.install(pkg, configs, options) end

---@class XmakeTools_nmake
nmake = {}

---@param pkg Package
---@param options? table
---@return table
function nmake.buildenvs(pkg, options) end

---@param pkg Package
---@param argv? table
---@param options? table
function nmake.make(pkg, argv, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function nmake.build(pkg, configs, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function nmake.install(pkg, configs, options) end

---@class XmakeTools_scons
scons = {}

---@param pkg Package
---@param options? table
---@return table
function scons.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function scons.build(pkg, configs, options) end

---@class XmakeTools_xmake
local XmakeBuildTool = {}

---@param pkg Package
---@param options? table
---@return table
function XmakeBuildTool.buildenvs(pkg, options) end

---@param pkg Package
---@param configs? table
---@param options? table
function XmakeBuildTool.install(pkg, configs, options) end

---@overload fun(name: 'package.tools.autoconf', options?: table): XmakeTools_autoconf
---@overload fun(name: 'package.tools.bazel', options?: table): XmakeTools_bazel
---@overload fun(name: 'package.tools.cmake', options?: table): XmakeTools_cmake
---@overload fun(name: 'package.tools.gn', options?: table): XmakeTools_gn
---@overload fun(name: 'package.tools.jom', options?: table): XmakeTools_jom
---@overload fun(name: 'package.tools.make', options?: table): XmakeTools_make
---@overload fun(name: 'package.tools.meson', options?: table): XmakeTools_meson
---@overload fun(name: 'package.tools.msbuild', options?: table): XmakeTools_msbuild
---@overload fun(name: 'package.tools.ninja', options?: table): XmakeTools_ninja
---@overload fun(name: 'package.tools.nmake', options?: table): XmakeTools_nmake
---@overload fun(name: 'package.tools.scons', options?: table): XmakeTools_scons
---@overload fun(name: 'package.tools.xmake', options?: table): XmakeTools_xmake
---@overload fun(name: 'core.project.project', options?: table): XmakeProject
---@overload fun(name: 'core.project.config', options?: table): XmakeConfig
---@overload fun(name: 'core.base.semver', options?: table): XmakeSemver
---@overload fun(name: 'core.base.json', options?: table): XmakeJson
---@overload fun(name: 'core.tool.compiler', options?: table): XmakeCompilerModule
---@overload fun(name: 'core.tool.linker', options?: table): XmakeLinkerModule
---@overload fun(name: 'lib.detect.find_tool', options?: table): fun(name: string, options?: table): XmakeTool?
---@param name string
---@param options? table
---@return any
function import(name, options) end

---@param name string
---@param options? table
---@return any
function inherit(name, options) end

---@param name string
---@param options? table
---@return XmakeTool?
function find_tool(name, options) end

---@param name string
---@param options? table
---@return table?
function find_package(name, options) end

---@param ... string|table
---@return table?
function find_packages(...) end

---@param block table
---@return any
function try(block) end

---@param block table
---@return table
function catch(block) end

---@param block table
---@return table
function finally(block) end

---@param message string
---@param ... any
function raise(message, ...) end

---@param template string
---@param ... any
---@return string
function format(template, ...) end

---@param template string
---@param ... any
---@return string
function vformat(template, ...) end

---@param message any
---@param ... any
function cprint(message, ...) end

---@param message any
---@param ... any
function cprintf(message, ...) end

---@param message any
---@param ... any
function dprint(message, ...) end

---@param message any
---@param ... any
function dprintf(message, ...) end

---@param message any
---@param ... any
function printf(message, ...) end

---@param message any
---@param ... any
function vprint(message, ...) end

---@param message any
---@param ... any
function vprintf(message, ...) end

---@param message any
---@param ... any
function wprint(message, ...) end

---@param value any
---@param options? table
---@return string
function todisplay(value, options) end

---@param value any
---@param ... any
---@return any
function val(value, ...) end

---@param value table
---@return function
---@return table
---@return integer
function irpairs(value) end
