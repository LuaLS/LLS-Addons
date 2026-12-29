---@meta

---@class Settings
local Config = {}

---@param key string
---@return string?
function Config:get(key) end

---@overload fun(key:string):boolean?
---@param key string
---@param default boolean
---@return boolean
function Config:get_bool(key, default) end

---@param key string
---@return core.NoiseParams?
function Config:get_np_group(key) end

---@param key string
---@return table<string,boolean>?
function Config:get_flags(key) end

---@param key string
---@return vector.Vector?
function Config:get_pos(key) end

---@param key string
---@param value string
function Config:set(key, value) end

---@param key string
---@param value boolean
function Config:set_bool(key, value) end

---@param key string
---@param value core.NoiseParams
function Config:set_np_group(key, value) end

---@param key string
---@param value core.Position
function Config:set_pos(key, value) end

---@param key string
---@return boolean
function Config:remove(key) end

---@return string[]
function Config:get_names() end

---@param key string
---@return boolean
function Config:has(key) end

---@return boolean
function Config:write() end

---@return table<string,any>
function Config:to_table() end

---@param path string
---@return Settings
function Settings(path) end


---@class core.PlayerInfo
---@field address string
---@field ip_version number
---@field min_rtt number
---@field max_rtt number
---@field avg_rtt number
---@field min_jitter number
---@field max_jitter number
---@field avg_jitter number
---@field connection_uptime number
---@field protocol_version number
---@field formspec_version number
---@field lang_code string
---@field version_string? string
---@field serialization_version? number
---@field major? number
---@field minor? number
---@field patch? number
---@field state? string

---@class core.WindowInfo
---@field size vector2.Vector
---@field max_formspec_size vector2.Vector
---@field real_gui_scaling number
---@field real_hud_scaling number
---@field touch_controls boolean

---@alias core.GameInfo {id:string,title:string,author:string,path:string}
---@alias core.Version {project:string,string:string,hash?:string,is_dev:boolean,proto_min:number,proto_max:number}
---@alias core.LogLevel 'none'|'error'|'warning'|'action'|'info'|'verbose'

---@return string?
function core.get_current_modname() end

---@param name string
---@return string?
function core.get_modpath(name) end

---@param loadOrder? boolean
---@return string[]
function core.get_modnames(loadOrder) end

---@return core.GameInfo
function core.get_game_info() end

---@return string
function core.get_worldpath() end

---@return string?
function core.get_mod_data_path() end

---@return string
function core.get_builtin_path() end

---@return string
function core.get_user_path() end

---@return boolean
function core.is_singleplayer() end

---@param features string|table
---@return boolean,table<string,boolean>
function core.has_feature(features) end

---@return core.Version
function core.get_version() end

---@return number
function core.get_us_time() end

---@return string
function core.get_last_run_mod() end

---@param name string
function core.set_last_run_mod(name) end

---@param message? string
---@param reconnect? boolean
---@param delay? number
function core.request_shutdown(message, reconnect, delay) end

function core.cancel_shutdown_requests() end

---@param name? string
---@param joined? boolean
---@return string
function core.get_server_status(name, joined) end

---@return number
function core.get_server_uptime() end

---@return number
function core.get_server_max_lag() end

---@param name string
---@return core.PlayerInfo?
function core.get_player_information(name) end

---@param name string
---@return core.WindowInfo?
function core.get_player_window_information(name) end

---@param name string
---@param radius number
---@return ...([vector.Vector,vector.Vector]|[nil,nil])
function core.get_player_radius_area(name, radius) end

---@param name string
---@return boolean
function core.player_exists(name) end

---@param name string
---@return boolean
function core.is_valid_player_name(name) end

---@param value any
---@return boolean
function core.is_player(value) end

---@param text string
function core.chat_send_all(text) end

---@param name string
---@param text string
function core.chat_send_player(name, text) end

---@param name string
---@param message string
---@return string
function core.format_chat_message(name, message) end

---@param name string
function core.send_join_message(name) end

---@param name string
---@param timedOut? boolean
function core.send_leave_message(name, timedOut) end

---@param name string
---@return number
function core.remove_player(name) end

---@return string
function core.get_ban_list() end

---@param playerOrIp string
---@return string
function core.get_ban_description(playerOrIp) end

---@param name string
---@return boolean
function core.ban_player(name) end

---@param playerOrIp string
---@return boolean
function core.unban_player_or_ip(playerOrIp) end

---@param name string
---@param reason? string
---@param reconnect? boolean
---@return boolean
function core.kick_player(name, reason, reconnect) end

---@param name string
---@param reason? string
---@param reconnect? boolean
---@return boolean
function core.disconnect_player(name, reason, reconnect) end

---@overload fun(message:string)
---@param level core.LogLevel
---@param message string
function core.log(level, message) end

---@param ... any
function core.debug(...) end

---@param name string
---@return boolean
function core.global_exists(name) end

---@return table?
function core.request_insecure_environment() end

---@param name string
---@param metatable table
function core.register_portable_metatable(name, metatable) end
