---@meta

---@param name string
---@param body? function|table
function target(name, body) end

---@param name string
---@param body? function|table
function option(name, body) end

---@param name string
---@param body? function|table
function rule(name, body) end

---@param name string
---@param body? function|table
function task(name, body) end

---@param name string
---@param body? function|table
function toolchain(name, body) end

---@param name string
---@param body? function|table
function package(name, body) end

---@param name string
---@param body? function|table
function platform(name, body) end

---@param name string
---@param body? function|table
function component(name, body) end

function target_end() end

function option_end() end

function rule_end() end

function task_end() end

function package_end() end

function platform_end() end

function toolchain_end() end

function component_end() end

function namespace_end() end

---@param name string
---@param body? function
function namespace(name, body) end

function interp_save_scope() end

function interp_restore_scope() end

---@return string?
function interp_get_scopekind() end

---@return string?
function interp_get_scopename() end

---@param ... string|table
function interp_add_scopeapis(...) end

---@param first string|table
---@param ... string|table
function add_defines(first, ...) end

---@param first string|table
---@param ... string|table
function add_undefines(first, ...) end

---@param first string|table
---@param ... string|table
function add_links(first, ...) end

---@param first string|table
---@param ... string|table
function add_syslinks(first, ...) end

---@param first string|table
---@param ... string|table
function add_linkgroups(first, ...) end

---@param first string|table
---@param ... string|table
function add_frameworks(first, ...) end

---@param first string|table
---@param ... string|table
function add_forceincludes(first, ...) end

---@param first string|table
---@param ... string|table
function add_rpathdirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_frameworkdirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_linkdirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_includedirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_sysincludedirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_embeddirs(first, ...) end

---@param first string|table
---@param ... string|table
function add_aicpuflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_arflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_ascflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_asflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_cflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_csflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_cuflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_culdflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_cxflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_cxxflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_dcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_fcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_gcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_kcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_ldflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_mrcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_ncflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_pcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_rcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_scarflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_scflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_shflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_zcflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_mflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_mxxflags(first, ...) end

---@param first string|table
---@param ... string|table
function add_mxflags(first, ...) end

---@param ... string|table
function remove_defines(...) end

---@param ... string|table
function remove_undefines(...) end

---@param ... string|table
function remove_links(...) end

---@param ... string|table
function remove_syslinks(...) end

---@param ... string|table
function remove_linkgroups(...) end

---@param ... string|table
function remove_frameworks(...) end

---@param ... string|table
function remove_forceincludes(...) end

---@param ... string|table
function remove_rpathdirs(...) end

---@param ... string|table
function remove_frameworkdirs(...) end

---@param ... string|table
function remove_linkdirs(...) end

---@param ... string|table
function remove_includedirs(...) end

---@param ... string|table
function remove_sysincludedirs(...) end

---@param ... string|table
function remove_embeddirs(...) end

---@param ... string|table
function remove_aicpuflags(...) end

---@param ... string|table
function remove_arflags(...) end

---@param ... string|table
function remove_ascflags(...) end

---@param ... string|table
function remove_asflags(...) end

---@param ... string|table
function remove_cflags(...) end

---@param ... string|table
function remove_csflags(...) end

---@param ... string|table
function remove_cuflags(...) end

---@param ... string|table
function remove_culdflags(...) end

---@param ... string|table
function remove_cxflags(...) end

---@param ... string|table
function remove_cxxflags(...) end

---@param ... string|table
function remove_dcflags(...) end

---@param ... string|table
function remove_fcflags(...) end

---@param ... string|table
function remove_gcflags(...) end

---@param ... string|table
function remove_kcflags(...) end

---@param ... string|table
function remove_ldflags(...) end

---@param ... string|table
function remove_mrcflags(...) end

---@param ... string|table
function remove_ncflags(...) end

---@param ... string|table
function remove_pcflags(...) end

---@param ... string|table
function remove_rcflags(...) end

---@param ... string|table
function remove_scarflags(...) end

---@param ... string|table
function remove_scflags(...) end

---@param ... string|table
function remove_shflags(...) end

---@param ... string|table
function remove_zcflags(...) end

---@param ... string|table
function remove_mflags(...) end

---@param ... string|table
function remove_mxxflags(...) end

---@param ... string|table
function remove_mxflags(...) end
