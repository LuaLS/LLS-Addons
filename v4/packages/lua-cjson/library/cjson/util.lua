---@meta cjson.util

local util = {}

---Represent a Lua value as text for inspection. Pass false for compact output.
---@param value any
---@param indent? string|false
---@param depth? integer
---@return string
function util.serialise_value(value, indent, depth) end

---Read all input from a file or standard input.
---@param filename? string
---@return string
function util.file_load(filename) end

---Write the supplied bytes to a file or, with a nil filename, standard output.
---@param filename string|nil
---@param data string|number
function util.file_save(filename, data) end

---@param left any
---@param right any
---@return boolean
function util.compare_values(left, right) end

---@return integer passed
---@return integer total
function util.run_test_summary() end

---@param testname string
---@param func function
---@param input table
---@param should_work boolean
---@param output table
---@return boolean correct
---@return table result
function util.run_test(testname, func, input, should_work, output) end

---@param tests table[]
function util.run_test_group(tests) end

---Execute the chunk in a supplied or fresh environment and return that environment.
---@overload fun(script: string): table
---@generic T: table
---@param script string
---@param env T
---@return T
function util.run_script(script, env) end

---Mark a table of acceptable results for comparison.
---@generic T: table
---@param values T
---@return T
function util.one_of(values) end

return util
