---@meta

---@class Light
local Methods = {}

function Methods:destroy() end

function Methods:draw() end

---@param brightness number
function Methods:setBrightness(brightness) end

---@param col Color
function Methods:setColor(col) end

---@param decay number
function Methods:setDecay(decay) end

---@param dietime number
function Methods:setDieTime(dietime) end

---@param dir Vector
function Methods:setDirection(dir) end

---@param ang number
function Methods:setInnerAngle(ang) end

---@param min number
function Methods:setMinLight(min) end

---@param on boolean
function Methods:setNoModel(on) end

---@param on boolean
function Methods:setNoWorld(on) end

---@param ang number
function Methods:setOuterAngle(ang) end

---@param pos Vector
function Methods:setPos(pos) end

---@param size number
function Methods:setSize(size) end

---@param style number
function Methods:setStyle(style) end
