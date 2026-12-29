---@meta

love.audio = {}

---@return string[]
function love.audio.getActiveEffects() end

---@return number
function love.audio.getActiveSourceCount() end

---@return love.DistanceModel
function love.audio.getDistanceModel() end

---@return number
function love.audio.getDopplerScale() end

---@param name string
---@param settings? table
---@return love.EffectSettings?
function love.audio.getEffect(name, settings) end

---@return number
function love.audio.getMaxSceneEffects() end

---@return number
function love.audio.getMaxSourceEffects() end

---@return number,number,number,number,number,number
function love.audio.getOrientation() end

---@return number,number,number
function love.audio.getPosition() end

---@return love.RecordingDevice[]
function love.audio.getRecordingDevices() end

---@return number
function love.audio.getSourceCount() end

---@return number,number,number
function love.audio.getVelocity() end

---@return number
function love.audio.getVolume() end

---@return boolean
function love.audio.isEffectsSupported() end

---@param sampleRate number
---@param bitDepth number
---@param channels number
---@param buffers? number
---@return love.Source?
function love.audio.newQueueableSource(sampleRate, bitDepth, channels, buffers) end

---@overload fun(source: love.SoundData): love.Source
---@overload fun(decoder: love.Decoder): love.Source
---@param source string|love.File|love.FileData
---@param kind 'stream'|'static'
---@return love.Source
function love.audio.newSource(source, kind) end

---@overload fun(source: love.Source, ...: love.Source)
---@overload fun(sources: love.Source[])
---@return love.Source[]
function love.audio.pause() end

---@overload fun(sources: love.Source[]): boolean
---@param ... love.Source
---@return boolean
function love.audio.play(...) end

---@param model love.DistanceModel
function love.audio.setDistanceModel(model) end

---@param scale number
function love.audio.setDopplerScale(scale) end

---@param name string
---@param settings? love.EffectSettings|false
---@return boolean
function love.audio.setEffect(name, settings) end

---@param mix boolean
---@return boolean
function love.audio.setMixWithSystem(mix) end

---@param fx number
---@param fy number
---@param fz number
---@param ux number
---@param uy number
---@param uz number
function love.audio.setOrientation(fx, fy, fz, ux, uy, uz) end

---@param x number
---@param y number
---@param z number
function love.audio.setPosition(x, y, z) end

---@param x number
---@param y number
---@param z number
function love.audio.setVelocity(x, y, z) end

---@param volume number
function love.audio.setVolume(volume) end

---@overload fun(sources: love.Source[])
---@param ... love.Source
function love.audio.stop(...) end

return love.audio
