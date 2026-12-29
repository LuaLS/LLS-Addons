---@meta

---@alias ccTweaked.colors.color integer
---@alias ccTweaked.colors.colorSet integer

colors = {}

---@param ... integer
---@return ccTweaked.colors.colorSet
function colors.combine(...) end

---@param base integer
---@param ... integer
---@return ccTweaked.colors.colorSet
function colors.subtract(base, ...) end

---@param set integer
---@param color integer
---@return boolean
function colors.test(set, color) end

---@param red number
---@param green number
---@param blue number
---@return integer
function colors.packRGB(red, green, blue) end

---@param rgb integer
---@return number,number,number
function colors.unpackRGB(rgb) end

---@overload fun(rgb: integer): (number,number,number)
---@param red number
---@param green number
---@param blue number
---@return integer
function colors.rgb8(red, green, blue) end

---@param color integer
---@return string
function colors.toBlit(color) end

---@param code string
---@return ccTweaked.colors.color?
function colors.fromBlit(code) end

---@type ccTweaked.colors.color
colors.white = 1

---@type ccTweaked.colors.color
colors.orange = 2

---@type ccTweaked.colors.color
colors.magenta = 4

---@type ccTweaked.colors.color
colors.lightBlue = 8

---@type ccTweaked.colors.color
colors.yellow = 16

---@type ccTweaked.colors.color
colors.lime = 32

---@type ccTweaked.colors.color
colors.pink = 64

---@type ccTweaked.colors.color
colors.gray = 128

---@type ccTweaked.colors.color
colors.lightGray = 256

---@type ccTweaked.colors.color
colors.cyan = 512

---@type ccTweaked.colors.color
colors.purple = 1024

---@type ccTweaked.colors.color
colors.blue = 2048

---@type ccTweaked.colors.color
colors.brown = 4096

---@type ccTweaked.colors.color
colors.green = 8192

---@type ccTweaked.colors.color
colors.red = 16384

---@type ccTweaked.colors.color
colors.black = 32768

colours = {}

---@param ... integer
---@return ccTweaked.colors.colorSet
function colours.combine(...) end

---@param base integer
---@param ... integer
---@return ccTweaked.colors.colorSet
function colours.subtract(base, ...) end

---@param set integer
---@param color integer
---@return boolean
function colours.test(set, color) end

---@param red number
---@param green number
---@param blue number
---@return integer
function colours.packRGB(red, green, blue) end

---@param rgb integer
---@return number,number,number
function colours.unpackRGB(rgb) end

---@overload fun(rgb: integer): (number,number,number)
---@param red number
---@param green number
---@param blue number
---@return integer
function colours.rgb8(red, green, blue) end

---@param color integer
---@return string
function colours.toBlit(color) end

---@param code string
---@return ccTweaked.colors.color?
function colours.fromBlit(code) end

---@type ccTweaked.colors.color
colours.white = 1

---@type ccTweaked.colors.color
colours.orange = 2

---@type ccTweaked.colors.color
colours.magenta = 4

---@type ccTweaked.colors.color
colours.lightBlue = 8

---@type ccTweaked.colors.color
colours.yellow = 16

---@type ccTweaked.colors.color
colours.lime = 32

---@type ccTweaked.colors.color
colours.pink = 64

---@type ccTweaked.colors.color
colours.grey = 128

---@type ccTweaked.colors.color
colours.lightGrey = 256

---@type ccTweaked.colors.color
colours.cyan = 512

---@type ccTweaked.colors.color
colours.purple = 1024

---@type ccTweaked.colors.color
colours.blue = 2048

---@type ccTweaked.colors.color
colours.brown = 4096

---@type ccTweaked.colors.color
colours.green = 8192

---@type ccTweaked.colors.color
colours.red = 16384

---@type ccTweaked.colors.color
colours.black = 32768
