---@meta

---@overload fun(): (number, number, number, number)
---@param x number
---@param y number
---@param width number
---@param height number
---@param intersect? boolean
---@return number,number,number,number
function clip(x, y, width, height, intersect) end

---@param x number
---@param y number
---@param color? number
function pset(x, y, color) end

---@param x number
---@param y number
---@return number
function pget(x, y) end

---@param x number
---@param y number
---@return number
function sget(x, y) end

---@param x number
---@param y number
---@param color? number
function sset(x, y, color) end

---@overload fun(sprite: number): number
---@param sprite number
---@param flag number
---@return boolean
function fget(sprite, flag) end

---@overload fun(sprite: number, mask: number)
---@param sprite number
---@param flag number
---@param enabled boolean
function fset(sprite, flag, enabled) end

---@overload fun(value: any, color?: number): number
---@param value any
---@param x number
---@param y number
---@param color? number
---@return number
function print(value, x, y, color) end

---@param x number
---@param y number
---@param color? number
---@return number,number,number
function cursor(x, y, color) end

---@param value? number
---@return number
function color(value) end

---@param color? number
function cls(color) end

---@param x? number
---@param y? number
---@return number,number
function camera(x, y) end

---@param x number
---@param y number
---@param radius number
---@param color? number
function circ(x, y, radius, color) end

---@param x number
---@param y number
---@param radius number
---@param color? number
function circfill(x, y, radius, color) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param color? number
function oval(x1, y1, x2, y2, color) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param color? number
function ovalfill(x1, y1, x2, y2, color) end

---@overload fun(color?: number)
---@overload fun(x: number, y: number, color?: number)
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param color? number
function line(x1, y1, x2, y2, color) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param color? number
function rect(x1, y1, x2, y2, color) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param color? number
function rectfill(x1, y1, x2, y2, color) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param radius number
---@param color? number
function rrect(x, y, width, height, radius, color) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param radius number
---@param color? number
function rrectfill(x, y, width, height, radius, color) end

---@overload fun()
---@overload fun(mapping: table, palette?: number)
---@param source number
---@param destination number
---@param palette? number
---@return number
function pal(source, destination, palette) end

---@overload fun(mask?: number): number
---@param color number
---@param transparent boolean
---@return boolean
function palt(color, transparent) end

---@param sprite number
---@param x number
---@param y number
---@param width? number
---@param height? number
---@param flipX? boolean
---@param flipY? boolean
function spr(sprite, x, y, width, height, flipX, flipY) end

---@param sourceX number
---@param sourceY number
---@param sourceWidth number
---@param sourceHeight number
---@param x number
---@param y number
---@param width? number
---@param height? number
---@param flipX? boolean
---@param flipY? boolean
function sspr(sourceX, sourceY, sourceWidth, sourceHeight, x, y, width, height, flipX, flipY) end

---@param pattern? number
---@return number
function fillp(pattern) end

---@param x number
---@param y number
---@return number
function mget(x, y) end

---@param x number
---@param y number
---@param sprite number
function mset(x, y, sprite) end

---@param cellX? number
---@param cellY? number
---@param x? number
---@param y? number
---@param cellsWide? number
---@param cellsHigh? number
---@param layers? number
function map(cellX, cellY, x, y, cellsWide, cellsHigh, layers) end

---@param cellX? number
---@param cellY? number
---@param x? number
---@param y? number
---@param cellsWide? number
---@param cellsHigh? number
---@param layers? number
function mapdraw(cellX, cellY, x, y, cellsWide, cellsHigh, layers) end

---@overload fun(precision: number)
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param mapX number
---@param mapY number
---@param stepX? number
---@param stepY? number
---@param layers? number
function tline(x1, y1, x2, y2, mapX, mapY, stepX, stepY, layers) end
