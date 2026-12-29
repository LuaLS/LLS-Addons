---@meta

---@class core.NoiseParams
---@field offset? number
---@field scale? number
---@field spread core.Position
---@field seed number
---@field octaves number
---@field persist? number
---@field persistence? number
---@field lacunarity? number
---@field flags? string

---@class ValueNoise
local Noise = {}

---@param pos core.Position2D
---@return number
function Noise:get_2d(pos) end

---@param pos core.Position
---@return number
function Noise:get_3d(pos) end


---@class ValueNoiseMap
local NoiseMap = {}

---@param pos core.Position2D
---@return number[][]
function NoiseMap:get_2d_map(pos) end

---@param pos core.Position
---@return number[][][]
function NoiseMap:get_3d_map(pos) end

---@param pos core.Position2D
---@param buffer? number[]
---@return number[]
function NoiseMap:get_2d_map_flat(pos, buffer) end

---@param pos core.Position
---@param buffer? number[]
---@return number[]
function NoiseMap:get_3d_map_flat(pos, buffer) end

---@param pos core.Position2D
function NoiseMap:calc_2d_map(pos) end

---@param pos core.Position
function NoiseMap:calc_3d_map(pos) end

---@param offset core.Position
---@param size core.Position
---@param buffer? number[]
---@return number[]
function NoiseMap:get_map_slice(offset, size, buffer) end


---@class PseudoRandom
local Pseudo = {}

---@param min? number
---@param max? number
---@return number
function Pseudo:next(min, max) end

---@return number
function Pseudo:get_state() end


---@class PcgRandom
local Pcg = {}

---@param min? number
---@param max? number
---@return number
function Pcg:next(min, max) end

---@param min number
---@param max number
---@param trials? number
---@return number
function Pcg:rand_normal_dist(min, max, trials) end

---@return string
function Pcg:get_state() end

---@param state string
function Pcg:set_state(state) end


---@class SecureRandom
local Random = {}

---@param count? number
---@return string
function Random:next_bytes(count) end

---@param seed number
---@return PseudoRandom
function PseudoRandom(seed) end

---@param seed number
---@param sequence? number
---@return PcgRandom
function PcgRandom(seed, sequence) end

---@return SecureRandom?
function SecureRandom() end

---@overload fun(seed:number,octaves:number,persistence:number,spread:number):ValueNoise
---@param params core.NoiseParams
---@return ValueNoise
function ValueNoise(params) end

---@param params core.NoiseParams
---@param size core.Position
---@return ValueNoiseMap
function ValueNoiseMap(params, size) end

---@deprecated
---@overload fun(seed:number,octaves:number,persistence:number,spread:number):ValueNoise
---@param params core.NoiseParams
---@return ValueNoise
function PerlinNoise(params) end

---@deprecated
---@param params core.NoiseParams
---@param size core.Position
---@return ValueNoiseMap
function PerlinNoiseMap(params, size) end

---@overload fun(seed:number,octaves:number,persistence:number,spread:number):ValueNoise
---@param params core.NoiseParams
---@return ValueNoise
function core.get_value_noise(params) end

---@param params core.NoiseParams
---@param size core.Position
---@return ValueNoiseMap
function core.get_value_noise_map(params, size) end

---@deprecated
---@overload fun(seed:number,octaves:number,persistence:number,spread:number):ValueNoise
---@param params core.NoiseParams
---@return ValueNoise
function core.get_perlin(params) end

---@deprecated
---@param params core.NoiseParams
---@param size core.Position
---@return ValueNoiseMap
function core.get_perlin_map(params, size) end
