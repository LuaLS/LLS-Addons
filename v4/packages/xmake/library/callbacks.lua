---@meta

---@class XmakeBuildOptions
---@field progress? number
---@field origin? function
---@field [string] any

---@class XmakeSourceBatch
---@field rulename string
---@field sourcekind? string
---@field sourcefiles string[]
---@field objectfiles? string[]
---@field dependfiles? string[]

---@alias(local) Xmake.TargetCallback fun(target:Target)
---@alias(local) Xmake.BuildCallback fun(target:Target,options:XmakeBuildOptions)
---@alias(local) Xmake.FileCallback fun(target:Target,sourcefile:string,options:XmakeBuildOptions)
---@alias(local) Xmake.BatchCallback fun(target:Target,batch:XmakeSourceBatch,options:XmakeBuildOptions)
---@alias(local) Xmake.CommandCallback fun(target:Target,commands:BatchCommands,options:XmakeBuildOptions)
---@alias(local) Xmake.FileCommandCallback fun(target:Target,commands:BatchCommands,sourcefile:string,options:XmakeBuildOptions)
---@alias(local) Xmake.BatchCommandCallback fun(target:Target,commands:BatchCommands,batch:XmakeSourceBatch,options:XmakeBuildOptions)
---@alias(local) Xmake.OptionCallback fun(option:Option)
---@alias(local) Xmake.FetchCallback fun(pkg:Package,options:table):table?
---@alias(local) Xmake.DownloadCallback fun(pkg:Package,options:table)
---@alias(local) Xmake.PackageCallback fun(pkg:Package)

---@overload fun(callback: fun(pkg: Package), options?: table)
---@overload fun(callback: fun(toolchain: Toolchain), options?: table)
---@overload fun(callback: fun(platform: Platform), options?: table)
---@overload fun(callback: Xmake.TargetCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.TargetCallback, scriptOrOptions: string|Xmake.TargetCallback|table, ...: string|Xmake.TargetCallback|table)
---@param callback string|Xmake.TargetCallback
function on_load(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_config(callback) end

---@overload fun(callback: fun(), options?: table)
---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_run(callback) end

---@overload fun(callback: fun(pkg: Package), options?: table)
---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_test(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_prepare(callback) end

---@overload fun(callback: Xmake.FileCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCallback, scriptOrOptions: string|Xmake.FileCallback|table, ...: string|Xmake.FileCallback|table)
---@param callback string|Xmake.FileCallback
function on_prepare_file(callback) end

---@overload fun(callback: Xmake.BatchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCallback, scriptOrOptions: string|Xmake.BatchCallback|table, ...: string|Xmake.BatchCallback|table)
---@param callback string|Xmake.BatchCallback
function on_prepare_files(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_link(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_build(callback) end

---@overload fun(callback: Xmake.FileCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCallback, scriptOrOptions: string|Xmake.FileCallback|table, ...: string|Xmake.FileCallback|table)
---@param callback string|Xmake.FileCallback
function on_build_file(callback) end

---@overload fun(callback: Xmake.BatchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCallback, scriptOrOptions: string|Xmake.BatchCallback|table, ...: string|Xmake.BatchCallback|table)
---@param callback string|Xmake.BatchCallback
function on_build_files(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_clean(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_package(callback) end

---@overload fun(callback: fun(pkg: Package), options?: table)
---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_install(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function on_uninstall(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function on_preparecmd(callback) end

---@overload fun(callback: Xmake.FileCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCommandCallback, scriptOrOptions: string|Xmake.FileCommandCallback|table, ...: string|Xmake.FileCommandCallback|table)
---@param callback string|Xmake.FileCommandCallback
function on_preparecmd_file(callback) end

---@overload fun(callback: Xmake.BatchCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCommandCallback, scriptOrOptions: string|Xmake.BatchCommandCallback|table, ...: string|Xmake.BatchCommandCallback|table)
---@param callback string|Xmake.BatchCommandCallback
function on_preparecmd_files(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function on_linkcmd(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function on_buildcmd(callback) end

---@overload fun(callback: Xmake.FileCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCommandCallback, scriptOrOptions: string|Xmake.FileCommandCallback|table, ...: string|Xmake.FileCommandCallback|table)
---@param callback string|Xmake.FileCommandCallback
function on_buildcmd_file(callback) end

---@overload fun(callback: Xmake.BatchCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCommandCallback, scriptOrOptions: string|Xmake.BatchCommandCallback|table, ...: string|Xmake.BatchCommandCallback|table)
---@param callback string|Xmake.BatchCommandCallback
function on_buildcmd_files(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function on_installcmd(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function on_uninstallcmd(callback) end

---@overload fun(callback: Xmake.TargetCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.TargetCallback, scriptOrOptions: string|Xmake.TargetCallback|table, ...: string|Xmake.TargetCallback|table)
---@param callback string|Xmake.TargetCallback
function before_load(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_config(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_run(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_test(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_prepare(callback) end

---@overload fun(callback: Xmake.FileCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCallback, scriptOrOptions: string|Xmake.FileCallback|table, ...: string|Xmake.FileCallback|table)
---@param callback string|Xmake.FileCallback
function before_prepare_file(callback) end

---@overload fun(callback: Xmake.BatchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCallback, scriptOrOptions: string|Xmake.BatchCallback|table, ...: string|Xmake.BatchCallback|table)
---@param callback string|Xmake.BatchCallback
function before_prepare_files(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_link(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_build(callback) end

---@overload fun(callback: Xmake.FileCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCallback, scriptOrOptions: string|Xmake.FileCallback|table, ...: string|Xmake.FileCallback|table)
---@param callback string|Xmake.FileCallback
function before_build_file(callback) end

---@overload fun(callback: Xmake.BatchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCallback, scriptOrOptions: string|Xmake.BatchCallback|table, ...: string|Xmake.BatchCallback|table)
---@param callback string|Xmake.BatchCallback
function before_build_files(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_clean(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_package(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_install(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function before_uninstall(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function before_preparecmd(callback) end

---@overload fun(callback: Xmake.FileCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCommandCallback, scriptOrOptions: string|Xmake.FileCommandCallback|table, ...: string|Xmake.FileCommandCallback|table)
---@param callback string|Xmake.FileCommandCallback
function before_preparecmd_file(callback) end

---@overload fun(callback: Xmake.BatchCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCommandCallback, scriptOrOptions: string|Xmake.BatchCommandCallback|table, ...: string|Xmake.BatchCommandCallback|table)
---@param callback string|Xmake.BatchCommandCallback
function before_preparecmd_files(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function before_linkcmd(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function before_buildcmd(callback) end

---@overload fun(callback: Xmake.FileCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCommandCallback, scriptOrOptions: string|Xmake.FileCommandCallback|table, ...: string|Xmake.FileCommandCallback|table)
---@param callback string|Xmake.FileCommandCallback
function before_buildcmd_file(callback) end

---@overload fun(callback: Xmake.BatchCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCommandCallback, scriptOrOptions: string|Xmake.BatchCommandCallback|table, ...: string|Xmake.BatchCommandCallback|table)
---@param callback string|Xmake.BatchCommandCallback
function before_buildcmd_files(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function before_installcmd(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function before_uninstallcmd(callback) end

---@overload fun(callback: Xmake.TargetCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.TargetCallback, scriptOrOptions: string|Xmake.TargetCallback|table, ...: string|Xmake.TargetCallback|table)
---@param callback string|Xmake.TargetCallback
function after_load(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_config(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_run(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_test(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_prepare(callback) end

---@overload fun(callback: Xmake.FileCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCallback, scriptOrOptions: string|Xmake.FileCallback|table, ...: string|Xmake.FileCallback|table)
---@param callback string|Xmake.FileCallback
function after_prepare_file(callback) end

---@overload fun(callback: Xmake.BatchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCallback, scriptOrOptions: string|Xmake.BatchCallback|table, ...: string|Xmake.BatchCallback|table)
---@param callback string|Xmake.BatchCallback
function after_prepare_files(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_link(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_build(callback) end

---@overload fun(callback: Xmake.FileCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCallback, scriptOrOptions: string|Xmake.FileCallback|table, ...: string|Xmake.FileCallback|table)
---@param callback string|Xmake.FileCallback
function after_build_file(callback) end

---@overload fun(callback: Xmake.BatchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCallback, scriptOrOptions: string|Xmake.BatchCallback|table, ...: string|Xmake.BatchCallback|table)
---@param callback string|Xmake.BatchCallback
function after_build_files(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_clean(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_package(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_install(callback) end

---@overload fun(callback: Xmake.BuildCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BuildCallback, scriptOrOptions: string|Xmake.BuildCallback|table, ...: string|Xmake.BuildCallback|table)
---@param callback string|Xmake.BuildCallback
function after_uninstall(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function after_preparecmd(callback) end

---@overload fun(callback: Xmake.FileCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCommandCallback, scriptOrOptions: string|Xmake.FileCommandCallback|table, ...: string|Xmake.FileCommandCallback|table)
---@param callback string|Xmake.FileCommandCallback
function after_preparecmd_file(callback) end

---@overload fun(callback: Xmake.BatchCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCommandCallback, scriptOrOptions: string|Xmake.BatchCommandCallback|table, ...: string|Xmake.BatchCommandCallback|table)
---@param callback string|Xmake.BatchCommandCallback
function after_preparecmd_files(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function after_linkcmd(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function after_buildcmd(callback) end

---@overload fun(callback: Xmake.FileCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FileCommandCallback, scriptOrOptions: string|Xmake.FileCommandCallback|table, ...: string|Xmake.FileCommandCallback|table)
---@param callback string|Xmake.FileCommandCallback
function after_buildcmd_file(callback) end

---@overload fun(callback: Xmake.BatchCommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.BatchCommandCallback, scriptOrOptions: string|Xmake.BatchCommandCallback|table, ...: string|Xmake.BatchCommandCallback|table)
---@param callback string|Xmake.BatchCommandCallback
function after_buildcmd_files(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function after_installcmd(callback) end

---@overload fun(callback: Xmake.CommandCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.CommandCallback, scriptOrOptions: string|Xmake.CommandCallback|table, ...: string|Xmake.CommandCallback|table)
---@param callback string|Xmake.CommandCallback
function after_uninstallcmd(callback) end

---@overload fun(callback: fun(pkg: Package))
---@overload fun(callback: fun(toolchain: Toolchain): boolean)
---@overload fun(callback: Xmake.OptionCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.OptionCallback, scriptOrOptions: string|Xmake.OptionCallback|table, ...: string|Xmake.OptionCallback|table)
---@param callback string|Xmake.OptionCallback
function on_check(callback) end

---@param callback fun(option:Option)
---@param options? table
function before_check(callback, options) end

---@param callback fun(option:Option)
---@param options? table
function after_check(callback, options) end

---@overload fun(callback: Xmake.FetchCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.FetchCallback, scriptOrOptions: string|Xmake.FetchCallback|table, ...: string|Xmake.FetchCallback|table)
---@param callback string|Xmake.FetchCallback
function on_fetch(callback) end

---@overload fun(callback: Xmake.DownloadCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.DownloadCallback, scriptOrOptions: string|Xmake.DownloadCallback|table, ...: string|Xmake.DownloadCallback|table)
---@param callback string|Xmake.DownloadCallback
function on_download(callback) end

---@overload fun(callback: Xmake.PackageCallback, options: table)
---@overload fun(patternOrCallback: string|Xmake.PackageCallback, scriptOrOptions: string|Xmake.PackageCallback|table, ...: string|Xmake.PackageCallback|table)
---@param callback string|Xmake.PackageCallback
function on_source(callback) end

---@param callback fun(pkg:Package,component:table)
---@param options? table
function on_component(callback, options) end
