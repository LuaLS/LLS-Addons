---@meta imap

---@class imap
imap = {}

---@return boolean
function imap.response_processed() end

---@param username string
---@param password string
---@param tag any
---@param debug? boolean
function imap.config(username, password, tag, debug) end

---@param socket any
function imap.login(socket) end

---@return string|integer
function imap.get_most_recent_num() end

---@param socket any
---@param mailbox string
function imap.examine(socket, mailbox) end

---@return string
function imap.get_header() end

---@param socket any
---@param msg_number string|integer
---@param field string
function imap.fetch_header(socket, msg_number, field) end

---@return string
function imap.get_body() end

---@param socket any
---@param msg_number string|integer
function imap.fetch_body_plain_text(socket, msg_number) end

---@param socket any
function imap.logout(socket) end

return true
