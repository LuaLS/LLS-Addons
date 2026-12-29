---@meta

--=== liquidcrystal ===

---@class lc
local lc = {}

---@class backend_obj
---@field command fun(self: backend_obj, command: integer): integer
---@field busy fun(self: backend_obj): boolean
---@field position fun(self: backend_obj): integer
---@field write fun(self: backend_obj, value: integer): integer
---@field read fun(self: backend_obj): integer?
---@field backlight fun(self: backend_obj, on: boolean): boolean

---Loading Liquidcrystal module returns initialization closure. It requires backend object and returns LCD object.
---@param backend backend_obj @backend object
---@param onelinemode? boolean @`true` to use one line mode, `false` to use two line mode
---@param eightdotsmode? boolean @`true` to use 5x8 dot font, `false` to use 5x10 dot font
---@param column_width? number @"number of characters in column. Used for offset calculations in function cursorMove. If set to `nil`,  \n functionality of cursorMove will be limited. For most displays column width is 20 characters."
---@return lc LCD_obj @screen object
---@nodiscard
local function create(backend, onelinemode, eightdotsmode, column_width) end

---Autoscroll text when printing. When turned off, cursor\
---moves and text stays still, when turned on, vice versa.
---@param on boolean @`true` to turn on, `false` to turn off
---@return any @sent data
function lc:autoscroll(on) end

---Control LCDs backlight. When using GPIO backend\
---without **bl** argument specification function does nothing.
---@param on boolean @`true` to turn on, `false` to turn off
---@return boolean @backlight status
function lc:backlight(on) end

---Control cursors blink mode.
---@param on boolean @`true` to turn on, `false` to turn off
---@return any @sent data
function lc:blink(on) end

---Get busy status of the LCD. When using GPIO backend\
---without rw argument specification function does nothing.
---@return boolean @"`true` if device is busy,  \n `false` if device is ready to receive commands"
function lc:busy() end

---Clear LCD screen.
---@return any @sent data
function lc:clear() end

---Move cursor one character to the left.
---@return any dat @sent data
function lc:cursorLeft() end

---Move cursor to position. If **row** not specified,\
---move cursor to address **col**.
---@param col integer @"new cursor position column.  \n If row not specified, new cursor position address"
---@param row? integer @new cursor position row or `nil`
---@return any @sent data
function lc:cursorMove(col, row) end

---Control cursors highlight mode.
---@param on boolean @`true` to turn on, `false` to turn off
---@return any @sent data
function lc:cursor(on) end

---Move cursor one character to the right.
---@return any @sent data
function lc:cursorRight() end

---Define new custom char. Up to 8 custom characters with indexes 0 to 7\
---may be defined in eight dot mode.
---@param index number @custom char index in range from 0 to 7
---@param bytes integer[] @"array of 8 bytes in eight bit mode or 11 bytes in ten bit mode  \n (eleventh line is a cursor line that can also be used) that defines new char bitmap  \n line by line"
---@return nil
function lc:customChar(index, bytes) end

---Turn display on and off. Does not affect display backlight.\
---Does not clear the display.
---@param on boolean @`true` to turn on, `false` to turn off
---@return any @sent data
function lc:display(on) end

---Reset cursor and screen position.
---@return any @sent data
function lc:home() end

---Print text left to right (default).
---@return any @sent data
function lc:leftToRight() end

---Get current position of the cursor. Position is 0 indexed.\
---When using GPIO backend without **rw** argument\
---specification function does nothing.
---@return number @0 indexed position of the cursor
---@nodiscard
function lc:position() end

---Return current character numerical representation. When\
---using GPIO backend without **rw** argument specification\
---function does nothing.
---@return number? @numerical representation of the current character
---@nodiscard
function lc:read() end

---Return custom char byte array. When using GPIO backend\
--- without **rw** argument specification function returns zeros.
---@param index integer custom char index in range from 0 to 7
---@return integer[] @table of size 8 in eight dot mode or 11 in ten dot mode.
---Each 8 bit number represents a character dot line
---@nodiscard
function lc:readCustom(index) end

---Print text right to left.
---@return any @sent data
function lc:rightToLeft() end

---Move text to the left.
---@return any @sent data
function lc:scrollLeft() end

---Move text to the right.
---@return any @sent data
function lc:scrollRight() end

---Print text. vararg - strings or char codes.
---@param ... string|number
---@return nil
function lc:write(...) end

return create
