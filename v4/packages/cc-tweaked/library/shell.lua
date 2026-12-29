---@meta

---@alias ccTweaked.shell.Completion fun(shell: table, index: integer, text: string, previous: string[]): string[]?

shell = {}

---@param command string
---@param ... string
---@return boolean
function shell.execute(command, ...) end

---@param ... string
---@return boolean
function shell.run(...) end

function shell.exit() end

---@return string
function shell.dir() end

---@param path string
function shell.setDir(path) end

---@return string
function shell.path() end

---@param path string
function shell.setPath(path) end

---@param path string
---@return string
function shell.resolve(path) end

---@param command string
---@return string?
function shell.resolveProgram(command) end

---@param includeHidden? boolean
---@return string[]
function shell.programs(includeHidden) end

---@param line string
---@return string[]?
function shell.complete(line) end

---@param prefix string
---@return string[]
function shell.completeProgram(prefix) end

---@param program string
---@param complete ccTweaked.shell.Completion
function shell.setCompletionFunction(program, complete) end

---@return table<string,{fnComplete:ccTweaked.shell.Completion}>
function shell.getCompletionInfo() end

---@return string
function shell.getRunningProgram() end

---@param command string
---@param program string
function shell.setAlias(command, program) end

---@param command string
function shell.clearAlias(command) end

---@return table<string,string>
function shell.aliases() end

---@param ... string
---@return integer?
function shell.openTab(...) end

---@param id integer
function shell.switchTab(id) end

multishell = {}

---@return integer?
function multishell.getFocus() end

---@param id integer
---@return boolean
function multishell.setFocus(id) end

---@param id integer
---@return string?
function multishell.getTitle(id) end

---@param id integer
---@param title string
function multishell.setTitle(id, title) end

---@return integer
function multishell.getCurrent() end

---@param environment table
---@param program string
---@param ... any
---@return integer
function multishell.launch(environment, program, ...) end

---@return integer
function multishell.getCount() end

help = {}

---@return string
function help.path() end

---@param path string
function help.setPath(path) end

---@param topic string
---@return string?
function help.lookup(topic) end

---@return string[]
function help.topics() end

---@param prefix string
---@return string[]
function help.completeTopic(prefix) end

parallel = {}

---@param ... function
---@return integer
function parallel.waitForAny(...) end

---@param ... function
function parallel.waitForAll(...) end

---@type string[]
arg = {}
