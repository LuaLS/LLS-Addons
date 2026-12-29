---@meta

love.math = {}

---@overload fun(red: number, green: number, blue: number, alpha: number): (number,number,number,number)
---@overload fun(red: number, green: number, blue: number, alpha: number|nil): (number,number,number,number?)
---@overload fun(color: number[]): (number,number,number,number?)
---@param red number
---@param green number
---@param blue number
---@return number,number,number,nil
function love.math.colorFromBytes(red, green, blue) end

---@overload fun(red: number, green: number, blue: number, alpha: number): (number,number,number,number)
---@overload fun(red: number, green: number, blue: number, alpha: number|nil): (number,number,number,number?)
---@overload fun(color: number[]): (number,number,number,number?)
---@param red number
---@param green number
---@param blue number
---@return number,number,number,nil
function love.math.colorToBytes(red, green, blue) end

---@param data string|love.Data
---@param format? love.CompressedDataFormat
---@param level? number
---@return love.CompressedData
function love.math.compress(data, format, level) end

---@overload fun(data: string|love.Data, format: love.CompressedDataFormat): string
---@param data love.CompressedData
---@return string
function love.math.decompress(data) end

---@overload fun(red: number, green: number, blue: number, alpha: number): (number,number,number,number)
---@overload fun(red: number, green: number, blue: number, alpha: number|nil): (number,number,number,number?)
---@overload fun(color: number[]): (number,number?,number?,number?)
---@overload fun(value: number): number
---@overload fun(first: number, second: number): (number,number)
---@param red number
---@param green number
---@param blue number
---@return number,number,number,nil
function love.math.gammaToLinear(red, green, blue) end

---@return number,number
function love.math.getRandomSeed() end

---@return string
function love.math.getRandomState() end

---@overload fun(...: number): boolean
---@param vertices number[]
---@return boolean
function love.math.isConvex(vertices) end

---@overload fun(red: number, green: number, blue: number, alpha: number): (number,number,number,number)
---@overload fun(red: number, green: number, blue: number, alpha: number|nil): (number,number,number,number?)
---@overload fun(color: number[]): (number,number?,number?,number?)
---@overload fun(value: number): number
---@overload fun(first: number, second: number): (number,number)
---@param red number
---@param green number
---@param blue number
---@return number,number,number,nil
function love.math.linearToGamma(red, green, blue) end

---@overload fun(...: number): love.BezierCurve
---@param vertices number[]
---@return love.BezierCurve
function love.math.newBezierCurve(vertices) end

---@param low? number
---@param high? number
---@return love.RandomGenerator
function love.math.newRandomGenerator(low, high) end

---@overload fun(x: number, y: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number): love.Transform
---@return love.Transform
function love.math.newTransform() end

---@param x number
---@param y? number
---@param z? number
---@param w? number
---@return number
function love.math.noise(x, y, z, w) end

---@overload fun(upper: number): number
---@overload fun(lower: number, upper: number): number
---@return number
function love.math.random() end

---@param stddev? number
---@param mean? number
---@return number
function love.math.randomNormal(stddev, mean) end

---@param low number
---@param high? number
function love.math.setRandomSeed(low, high) end

---@param state string
function love.math.setRandomState(state) end

---@overload fun(x1: number, y1: number, x2: number, y2: number, x3: number, y3: number, ...: number): number[][]
---@param vertices number[]
---@return number[][]
function love.math.triangulate(vertices) end

return love.math
