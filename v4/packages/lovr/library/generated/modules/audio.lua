---@meta

lovr.audio = {}

---@param type? AudioType
---@return string|nil, userdata|nil
function lovr.audio.getDevice(type) end

---@param type? AudioType
---@return Lovr.Audio.GetDevices.Devices[]
function lovr.audio.getDevices(type) end

---@return number, number, number, number
function lovr.audio.getOrientation() end

---@return number, number, number, number, number, number, number
function lovr.audio.getPose() end

---@return number, number, number
function lovr.audio.getPosition() end

---@return number
function lovr.audio.getSampleRate() end

---@return AudioStream
function lovr.audio.getStream() end

---@param units? VolumeUnit
---@return number
function lovr.audio.getVolume(units) end

---@param type? AudioType
---@return boolean
function lovr.audio.isStarted(type) end

---@overload fun(modelData: ModelData, material?: AudioMaterial|AudioMaterial[]): AudioMesh
---@overload fun(mesh: Mesh, material?: AudioMaterial|AudioMaterial[]): AudioMesh
---@param vertices table
---@param indices table
---@param material? AudioMaterial|AudioMaterial[]
---@return AudioMesh
function lovr.audio.newAudioMesh(vertices, indices, material) end

---@overload fun(sound: Sound, options?: Lovr.Audio.NewSource.Options): Source
---@overload fun(stream: Sound, options?: Lovr.Audio.NewSource.Options): Source
---@param file string|Blob
---@param options? Lovr.Audio.NewSource.Options
---@return Source
function lovr.audio.newSource(file, options) end

---@param type? AudioType
---@param id? userdata
---@param stream? AudioStream|boolean
---@param mode? AudioShareMode
---@return boolean
function lovr.audio.setDevice(type, id, stream, mode) end

---@overload fun()
---@param file string|Blob
function lovr.audio.setHRTF(file) end

---@overload fun(orientation: quaternion)
---@param angle number
---@param ax number
---@param ay number
---@param az number
function lovr.audio.setOrientation(angle, ax, ay, az) end

---@overload fun(position: vector, orientation: quaternion)
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function lovr.audio.setPose(x, y, z, angle, ax, ay, az) end

---@overload fun(position: vector)
---@param x number
---@param y number
---@param z number
function lovr.audio.setPosition(x, y, z) end

---@param volume number
---@param units? VolumeUnit
function lovr.audio.setVolume(volume, units) end

---@param type? AudioType
---@return ...([true]|[false,string])
function lovr.audio.start(type) end

---@param type? AudioType
---@return ...([true]|[false,string])
function lovr.audio.stop(type) end

---@param dt number
function lovr.audio.update(dt) end
