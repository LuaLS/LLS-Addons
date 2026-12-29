---@meta

---@class gpio4bitCfg
---@field rs? integer
---@field rw? integer
---@field en? integer
---@field backlight? integer
---@field d4? integer
---@field d5? integer
---@field d6? integer
---@field d7? integer

---Loading GPIO 4 bit backend module returns initialization closure.\
---It configures GPIO 4 bit backend and returns backend object.
---@param tbl gpio4bitCfg @>
--- - **rs**: GPIO pin connected to RS pin. Defaults to 0
--- - **rw**: GPIO pin connected to RW pin. If set to `nil` then busy returns false,\
---position returns 0 and read returns nil. Note that\
---RW pin must be pulled to the ground if not connected to GPIO
--- - **en**: GPIO pin connected to EN pin. Defaults to 1
--- - **backlight**: GPIO pin controlling backlight. It is assumed, that high level\
---turns backlight on, low level turns backlight off. If set to `nil`\
---then backlight function will not be available
--- - **d4**: GPIO pin connected to D4 pin. Defaults to 2
--- - **d5**: GPIO pin connected to D5 pin. Defaults to 3
--- - **d6**: GPIO pin connected to D6 pin. Defaults to 4
--- - **d7**: GPIO pin connected to D7 pin. Defaults to 5
---@return backend_obj @backend object
---@nodiscard
local function create(tbl) end

return create
