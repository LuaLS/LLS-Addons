---@meta

love.data = {}

---@overload fun(container: 'data', format: love.CompressedDataFormat, data: string|love.Data, level?: number): love.CompressedData
---@param container 'string'
---@param format love.CompressedDataFormat
---@param data string|love.Data
---@param level? number
---@return string
function love.data.compress(container, format, data, level) end

---@overload fun(container: 'data', format: love.EncodeFormat, data: string|love.Data): love.ByteData
---@param container 'string'
---@param format love.EncodeFormat
---@param data string|love.Data
---@return string
function love.data.decode(container, format, data) end

---@overload fun(container: 'data', data: love.CompressedData): love.ByteData
---@overload fun(container: 'string', format: love.CompressedDataFormat, data: string|love.Data): string
---@overload fun(container: 'data', format: love.CompressedDataFormat, data: string|love.Data): love.ByteData
---@param container 'string'
---@param data love.CompressedData
---@return string
function love.data.decompress(container, data) end

---@overload fun(container: 'data', format: love.EncodeFormat, data: string|love.Data, lineLength?: number): love.ByteData
---@param container 'string'
---@param format love.EncodeFormat
---@param data string|love.Data
---@param lineLength? number
---@return string
function love.data.encode(container, format, data, lineLength) end

---@param format string
---@return number
function love.data.getPackedSize(format) end

---@overload fun(container: 'string', algorithm: love.HashFunction, data: string|love.Data): string
---@overload fun(container: 'data', algorithm: love.HashFunction, data: string|love.Data): love.ByteData
---@param algorithm love.HashFunction
---@param data string|love.Data
---@return string
function love.data.hash(algorithm, data) end

---@overload fun(data: string|love.Data, offset?: number, size?: number): love.ByteData
---@param size number
---@return love.ByteData
function love.data.newByteData(size) end

---@param data love.Data
---@param offset number
---@param size number
---@return love.DataView
function love.data.newDataView(data, offset, size) end

---@overload fun(container: 'data', format: string, ...: any): love.ByteData
---@overload fun(buffer: love.ByteData, offset: number, format: string, ...: any): love.ByteData
---@param container 'string'
---@param format string
---@param ... any
---@return string
function love.data.pack(container, format, ...) end

---@param format string
---@param data string|love.Data
---@param offset? number
---@return ...any
function love.data.unpack(format, data, offset) end

return love.data
