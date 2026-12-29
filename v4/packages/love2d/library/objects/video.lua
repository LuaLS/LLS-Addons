---@meta

---@class love.VideoStream: love.Stream
local VideoStream = {}

---@return string
function VideoStream:getFilename() end

---@return boolean
function VideoStream:isPlaying() end

function VideoStream:pause() end

function VideoStream:play() end

function VideoStream:rewind() end

---@param offset number
function VideoStream:seek(offset) end

---@param source? love.Source|love.VideoStream
function VideoStream:setSync(source) end

---@return number
function VideoStream:tell() end
