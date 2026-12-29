---@meta

notification = {}

---@param text string
---@param type number
---@param length number
function notification.addLegacy(text, type, length) end

---@param id string
---@param text string
---@param progress? number
function notification.addProgress(id, text, progress) end

---@param id string
function notification.kill(id) end
