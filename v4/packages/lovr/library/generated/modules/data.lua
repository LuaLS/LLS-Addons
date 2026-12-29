---@meta

lovr.data = {}

---@param capacity number
---@param format? SampleFormat
---@param channels number
---@param rate? number
---@return AudioStream
function lovr.data.newAudioStream(capacity, format, channels, rate) end

---@overload fun(contents: string, name?: string): Blob
---@overload fun(source: Blob, name?: string): Blob
---@param size number
---@param name? string
---@return Blob
function lovr.data.newBlob(size, name) end

---@param parent Blob
---@param offset number
---@param extent? number
---@param name? string
---@return Blob
function lovr.data.newBlobView(parent, offset, extent, name) end

---@overload fun(width: number, height: number, format?: TextureFormat, data?: Blob): Image
---@overload fun(source: Image): Image
---@param file string|Blob
---@return Image
function lovr.data.newImage(file) end

---@param file string|Blob
---@return ModelData
function lovr.data.newModelData(file) end

---@overload fun(size?: number): Rasterizer
---@param file string|Blob
---@param size? number
---@return Rasterizer
function lovr.data.newRasterizer(file, size) end

---@overload fun(file: string|Blob, decode?: boolean): Sound
---@param frames number
---@param format? SampleFormat
---@param channels? number
---@param sampleRate? number
---@param contents? Blob
---@return Sound
function lovr.data.newSound(frames, format, channels, sampleRate, contents) end
