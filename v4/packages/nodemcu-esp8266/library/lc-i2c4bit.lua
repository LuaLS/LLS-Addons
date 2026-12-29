---@meta

---@class i2c4bitCfg
---@field sda? integer
---@field scl? integer
---@field id? integer
---@field address? integer
---@field speed? integer
---@field rs? integer
---@field rw? integer
---@field en? integer
---@field backlight? integer
---@field d4? integer
---@field d5? integer
---@field d6? integer
---@field d7? integer

---Loading I²C backend module returns initialization closure.\
---It configures I²C backend and returns backend object.
---@param tbl i2c4bitCfg @In most cases only **sda** and **scl** parameters are required
--- - **sda**: I²C data pin. If set to `nil`,\
---I²C bus initialization step via `i2c.setup` will be skipped
--- - **scl**: I²C clock pin. If set to `nil`,\
---I²C bus initialization step via `i2c.setup` will be skipped
--- - **id**: I²C bus ID. Defaults to 0
--- - **address**: chip I²C address. Defaults to 0x27 (default PCF8574 address)
--- - **speed**: I²C speed. Defaults to i2c.SLOW
--- - **rs**: bit position assigned to RS pin in I²C word. Defaults to 0
--- - **rw**: bit position assigned to RW pin in I²C word. Defaults to 1
--- - **en**: bit position assigned to EN pin in I²C word. Defaults to 2
--- - **backlight**: bit position assigned to backlight pin in I²C word. Defaults to 3
--- - **d4**: bit position assigned to D4 pin in I²C word. Defaults to 4
--- - **d5**: bit position assigned to D5 pin in I²C word. Defaults to 5
--- - **d6**: bit position assigned to D6 pin in I²C word. Defaults to 6
--- - **d7**: bit position assigned to D7 pin in I²C word. Defaults to 7
---@return backend_obj @backend object
---@nodiscard
local function create(tbl) end

return create
