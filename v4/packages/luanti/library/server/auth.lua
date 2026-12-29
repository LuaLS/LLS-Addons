---@meta

---@class core.AuthData
---@field password string
---@field privileges core.Privileges
---@field last_login? number

---@class core.AuthHandler
---@field get_auth fun(name:string):core.AuthData?
---@field create_auth fun(name:string,password:string)
---@field delete_auth? fun(name:string):boolean
---@field set_password fun(name:string,password:string):boolean
---@field set_privileges fun(name:string,privileges:core.Privileges)
---@field reload? fun():boolean
---@field record_login? fun(name:string)
---@field iterate? fun():function

---@param text string
---@param delimiter? string
---@return core.Privileges
function core.string_to_privs(text, delimiter) end

---@param privileges core.Privileges
---@param delimiter? string
---@return string
function core.privs_to_string(privileges, delimiter) end

---@param name string
---@return core.Privileges
function core.get_player_privs(name) end

---@overload fun(player:Player|string,privs:core.Privileges):(...([true,string]|[false,string[]]))
---@param player Player|string
---@param ... string
---@return ...([true,string]|[false,string[]])
function core.check_player_privs(player, ...) end

---@param name string
---@param entry string
---@param password string
---@return boolean
function core.check_password_entry(name, entry, password) end

---@param name string
---@param password string
---@return string
function core.get_password_hash(name, password) end

---@param name string
---@return string?
function core.get_player_ip(name) end

---@return core.AuthHandler
function core.get_auth_handler() end

---@param name? string
function core.notify_authentication_modified(name) end

---@param name string
---@param hash string
---@return boolean?
function core.set_player_password(name, hash) end

---@param name string
---@param privileges core.Privileges
function core.set_player_privs(name, privileges) end

---@param name string
---@param changes core.Privileges
function core.change_player_privs(name, changes) end

---@param name string
---@return boolean?
function core.remove_player_auth(name) end

---@return boolean?
function core.auth_reload() end
