---@meta

---@class ccTweaked.term.Redirect
local Redirect = {}

---@param text string|number
function Redirect.write(text) end

---@param lines integer
function Redirect.scroll(lines) end

---@return integer,integer
function Redirect.getCursorPos() end

---@param x integer
---@param y integer
function Redirect.setCursorPos(x, y) end

---@return boolean
function Redirect.getCursorBlink() end

---@param blink boolean
function Redirect.setCursorBlink(blink) end

---@return integer,integer
function Redirect.getSize() end

function Redirect.clear() end

function Redirect.clearLine() end

---@param text string
---@param foreground string
---@param background string
function Redirect.blit(text, foreground, background) end

---@return boolean
function Redirect.isColor() end

---@return ccTweaked.colors.color
function Redirect.getTextColor() end

---@param color integer
function Redirect.setTextColor(color) end

---@return ccTweaked.colors.color
function Redirect.getBackgroundColor() end

---@param color integer
function Redirect.setBackgroundColor(color) end

---@param color integer
---@return number,number,number
function Redirect.getPaletteColor(color) end

---@overload fun(color: integer, rgb: integer)
---@param color integer
---@param red number
---@param green number
---@param blue number
function Redirect.setPaletteColor(color, red, green, blue) end

---@return boolean
function Redirect.isColour() end

---@return ccTweaked.colors.color
function Redirect.getTextColour() end

---@param color integer
function Redirect.setTextColour(color) end

---@return ccTweaked.colors.color
function Redirect.getBackgroundColour() end

---@param color integer
function Redirect.setBackgroundColour(color) end

---@param color integer
---@return number,number,number
function Redirect.getPaletteColour(color) end

---@overload fun(color: integer, rgb: integer)
---@param color integer
---@param red number
---@param green number
---@param blue number
function Redirect.setPaletteColour(color, red, green, blue) end

---@class ccTweaked.term.Window: ccTweaked.term.Redirect
local Window = {}

---@param y integer
---@return string,string,string
function Window.getLine(y) end

---@param visible boolean
function Window.setVisible(visible) end

---@return boolean
function Window.isVisible() end

function Window.redraw() end

function Window.restoreCursor() end

---@return integer,integer
function Window.getPosition() end

---@param x integer
---@param y integer
---@param width? integer
---@param height? integer
---@param parent? ccTweaked.term.Redirect
function Window.reposition(x, y, width, height, parent) end

term = {}

---@param text string|number
function term.write(text) end

---@param lines integer
function term.scroll(lines) end

---@return integer,integer
function term.getCursorPos() end

---@param x integer
---@param y integer
function term.setCursorPos(x, y) end

---@return boolean
function term.getCursorBlink() end

---@param blink boolean
function term.setCursorBlink(blink) end

---@return integer,integer
function term.getSize() end

function term.clear() end

function term.clearLine() end

---@param text string
---@param foreground string
---@param background string
function term.blit(text, foreground, background) end

---@return boolean
function term.isColor() end

---@return ccTweaked.colors.color
function term.getTextColor() end

---@param color integer
function term.setTextColor(color) end

---@return ccTweaked.colors.color
function term.getBackgroundColor() end

---@param color integer
function term.setBackgroundColor(color) end

---@param color integer
---@return number,number,number
function term.getPaletteColor(color) end

---@overload fun(color: integer, rgb: integer)
---@param color integer
---@param red number
---@param green number
---@param blue number
function term.setPaletteColor(color, red, green, blue) end

---@return boolean
function term.isColour() end

---@return ccTweaked.colors.color
function term.getTextColour() end

---@param color integer
function term.setTextColour(color) end

---@return ccTweaked.colors.color
function term.getBackgroundColour() end

---@param color integer
function term.setBackgroundColour(color) end

---@param color integer
---@return number,number,number
function term.getPaletteColour(color) end

---@overload fun(color: integer, rgb: integer)
---@param color integer
---@param red number
---@param green number
---@param blue number
function term.setPaletteColour(color, red, green, blue) end

---@param target ccTweaked.term.Redirect
---@return ccTweaked.term.Redirect
function term.redirect(target) end

---@return ccTweaked.term.Redirect
function term.current() end

---@return ccTweaked.term.Redirect
function term.native() end

---@param color integer
---@return number,number,number
function term.nativePaletteColor(color) end

---@param color integer
---@return number,number,number
function term.nativePaletteColour(color) end

window = {}

---@param parent ccTweaked.term.Redirect
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param visible? boolean
---@return ccTweaked.term.Window
function window.create(parent, x, y, width, height, visible) end

paintutils = {}

---@param text string
---@return integer[][]
function paintutils.parseImage(text) end

---@param path string
---@return integer[][]?
function paintutils.loadImage(path) end

---@param x integer
---@param y integer
---@param color? integer
function paintutils.drawPixel(x, y, color) end

---@param x1 integer
---@param y1 integer
---@param x2 integer
---@param y2 integer
---@param color? integer
function paintutils.drawLine(x1, y1, x2, y2, color) end

---@param x1 integer
---@param y1 integer
---@param x2 integer
---@param y2 integer
---@param color? integer
function paintutils.drawBox(x1, y1, x2, y2, color) end

---@param x1 integer
---@param y1 integer
---@param x2 integer
---@param y2 integer
---@param color? integer
function paintutils.drawFilledBox(x1, y1, x2, y2, color) end

---@param image integer[][]
---@param x integer
---@param y integer
function paintutils.drawImage(image, x, y) end
