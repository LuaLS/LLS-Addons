---@meta

net = {}

function net.abort() end

---@return boolean
function net.canReadStream() end

---@return boolean, number
function net.canWriteStream() end

function net.cancelStream() end

---@return number
function net.getBitsLeft() end

---@return number
function net.getBytesLeft() end

---@return number
function net.getStreamProgress() end

---@return boolean, boolean
function net.isStreaming() end

---@return Angle
function net.readAngle() end

---@return number
function net.readBit() end

---@return boolean
function net.readBool() end

---@return Color
function net.readColor() end

---@param n number
---@return string
function net.readData(n) end

---@return number
function net.readDouble() end

---@param callback? function
---@return Entity?
function net.readEntity(callback) end

---@return number
function net.readFloat() end

---@param n number
---@return number
function net.readInt(n) end

---@return VMatrix
function net.readMatrix() end

---@param cb fun(data:string?)
function net.readStream(cb) end

---@return string
function net.readString() end

---@return table
function net.readTable() end

---@return any
function net.readType() end

---@param n number
---@return number
function net.readUInt(n) end

---@return string
function net.readUInt64() end

---@return Vector
function net.readVector() end

---@param name string
---@param func? fun(length:number,sender:Player?)
function net.receive(name, func) end

---@param target? Player|table
---@param unreliable? boolean
function net.send(target, unreliable) end

---@param pos Vector
---@param unreliable? boolean
function net.sendPVS(pos, unreliable) end

---@param name string
function net.start(name) end

---@param t Angle
function net.writeAngle(t) end

---@param t number
function net.writeBit(t) end

---@param t boolean
function net.writeBool(t) end

---@param t Color
function net.writeColor(t) end

---@param t string
---@param n number
function net.writeData(t, n) end

---@param t number
function net.writeDouble(t) end

---@param t Entity
function net.writeEntity(t) end

---@param t number
function net.writeFloat(t) end

---@param t number
---@param n number
function net.writeInt(t, n) end

---@param t VMatrix
function net.writeMatrix(t) end

---@param str string
---@param compress? boolean
function net.writeStream(str, compress) end

---@param t string
function net.writeString(t) end

---@param t table
---@return number
function net.writeTable(t) end

---@param v any
---@return number
function net.writeType(v) end

---@param t number
---@param n number
function net.writeUInt(t, n) end

---@param t string
function net.writeUInt64(t) end

---@param t Vector
function net.writeVector(t) end
