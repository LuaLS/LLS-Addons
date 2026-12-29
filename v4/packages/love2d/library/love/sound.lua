---@meta

love.sound = {}

---@param file string|love.File|love.FileData
---@param bufferSize? number
---@return love.Decoder
function love.sound.newDecoder(file, bufferSize) end

---@overload fun(samples: number, rate?: number, bits?: number, channels?: number): love.SoundData
---@param source string|love.File|love.FileData|love.Decoder
---@return love.SoundData
function love.sound.newSoundData(source) end

return love.sound
