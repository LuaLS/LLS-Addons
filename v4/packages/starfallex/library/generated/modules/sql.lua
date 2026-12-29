---@meta

sql = {}

---@param str string
---@param bNoQuotes boolean
---@return string
function sql.SQLStr(str, bNoQuotes) end

---@param query string
---@return table?
function sql.query(query) end

---@param tabname string
---@return boolean
function sql.tableExists(tabname) end

---@param tabname string
---@return boolean
function sql.tableRemove(tabname) end
