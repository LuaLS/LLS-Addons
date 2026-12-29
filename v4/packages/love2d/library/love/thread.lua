---@meta

love.thread = {}

---@param name string
---@return love.Channel
function love.thread.getChannel(name) end

---@return love.Channel
function love.thread.newChannel() end

---@param source string|love.File|love.FileData
---@return love.Thread
function love.thread.newThread(source) end

return love.thread
