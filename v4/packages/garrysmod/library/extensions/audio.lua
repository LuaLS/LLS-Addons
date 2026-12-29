---@meta

---@class IGModAudioChannel
local IGModAudioChannel = {}

---@return boolean
function IGModAudioChannel:IsValid() end

function IGModAudioChannel:Play() end

function IGModAudioChannel:Pause() end

function IGModAudioChannel:Stop() end

---@return number
function IGModAudioChannel:GetState() end

---@return number
function IGModAudioChannel:GetTime() end

---@param seconds number
function IGModAudioChannel:SetTime(seconds) end

---@return number
function IGModAudioChannel:GetLength() end

---@return number
function IGModAudioChannel:GetPlaybackRate() end

---@param rate number
function IGModAudioChannel:SetPlaybackRate(rate) end

---@return number
function IGModAudioChannel:GetVolume() end

---@param volume number
function IGModAudioChannel:SetVolume(volume) end

---@return number
---@return number
function IGModAudioChannel:GetLevel() end

---@return number
function IGModAudioChannel:GetSamplingRate() end

---@return number
function IGModAudioChannel:GetBitsPerSample() end

---@return number
function IGModAudioChannel:GetAverageBitRate() end

---@return string
function IGModAudioChannel:GetFileName() end

---@return Vector
function IGModAudioChannel:GetPos() end

---@param position Vector
---@param direction? Vector
function IGModAudioChannel:SetPos(position, direction) end

---@return number
---@return number
function IGModAudioChannel:Get3DFadeDistance() end

---@param minimum number
---@param maximum number
function IGModAudioChannel:Set3DFadeDistance(minimum, maximum) end

---@return number
---@return number
---@return number
function IGModAudioChannel:Get3DCone() end

---@param innerAngle number
---@param outerAngle number
---@param outerVolume number
function IGModAudioChannel:Set3DCone(innerAngle, outerAngle, outerVolume) end

---@return boolean
function IGModAudioChannel:Is3D() end

---@return boolean
function IGModAudioChannel:IsOnline() end

---@return boolean
function IGModAudioChannel:IsBlockStreamed() end

---@return boolean
function IGModAudioChannel:IsLooping() end

---@param enabled boolean
function IGModAudioChannel:EnableLooping(enabled) end

---@param samples number[]
---@param size number
---@return number
function IGModAudioChannel:FFT(samples, size) end

---@return string?
function IGModAudioChannel:GetTagsHTTP() end

---@return string?
function IGModAudioChannel:GetTagsID3() end

---@return string?
function IGModAudioChannel:GetTagsMeta() end

---@alias GModAudioCallback fun(channel: IGModAudioChannel?, errorId: number?, errorName: string?)

---@class GModSoundData
---@field name string
---@field sound string|string[]
---@field channel? number
---@field volume? number|number[]
---@field level? number
---@field pitch? number|number[]
---@field flags? number
---@field dsp? number

sound = {}

---@param definition GModSoundData
function sound.Add(definition) end

---@param name string
---@return GModSoundData?
function sound.GetProperties(name) end

---@return string[]
function sound.GetTable() end

---@param path string
---@param position Vector
---@param level? number
---@param pitch? number
---@param volume? number
function sound.Play(path, position, level, pitch, volume) end

---@param path string
---@param flags string
---@param callback GModAudioCallback
function sound.PlayFile(path, flags, callback) end

---@param url string
---@param flags string
---@param callback GModAudioCallback
function sound.PlayURL(url, flags, callback) end

---@param name string
---@param sampleRate number
---@param duration number
---@param generator fun(index:number):number
---@return string
function sound.Generate(name, sampleRate, duration, generator) end

soundscape = {}

---@param name string
---@param definition table
function soundscape.Add(name, definition) end
