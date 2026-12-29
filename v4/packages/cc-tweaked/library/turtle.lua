---@meta

---@class ccTweaked.Item
---@field name string
---@field count integer
---@field nbt? string
---@field displayName? string
---@field damage? integer
---@field maxDamage? integer
---@field maxCount? integer
---@field durability? number
---@field tags? table<string,boolean>
---@field enchantments? {name:string, level:integer, displayName:string}[]
---@field [string] any

---@class ccTweaked.Block
---@field name string
---@field state table<string,any>
---@field tags table<string,boolean>
---@field nbt? table

turtle = {}

---@return integer|'unlimited'
function turtle.getFuelLevel() end

---@return integer|'unlimited'
function turtle.getFuelLimit() end

---@return integer
function turtle.getSelectedSlot() end

---@param slot? integer
---@return integer
function turtle.getItemSpace(slot) end

---@param slot? integer
---@return integer
function turtle.getItemCount(slot) end

---@param slot? integer
---@param detailed? boolean
---@return ccTweaked.Item?
function turtle.getItemDetail(slot, detailed) end

---@return ccTweaked.Item?
function turtle.getEquippedLeft() end

---@return ccTweaked.Item?
function turtle.getEquippedRight() end

---@param slot integer
---@return boolean
function turtle.select(slot) end

---@param slot integer
---@return boolean
function turtle.compareTo(slot) end

---@param side? 'left'|'right'
---@return ...([true]|[false,string])
function turtle.dig(side) end

---@param side? 'left'|'right'
---@return ...([true]|[false,string])
function turtle.attack(side) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.drop(count) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.suck(count) end

---@param text? string
---@return ...([true]|[false,string])
function turtle.place(text) end

---@return boolean
function turtle.compare() end

---@return boolean
function turtle.detect() end

---@return ...([true,ccTweaked.Block]|[false,string])
function turtle.inspect() end

---@param side? 'left'|'right'
---@return ...([true]|[false,string])
function turtle.digUp(side) end

---@param side? 'left'|'right'
---@return ...([true]|[false,string])
function turtle.attackUp(side) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.dropUp(count) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.suckUp(count) end

---@param text? string
---@return ...([true]|[false,string])
function turtle.placeUp(text) end

---@return boolean
function turtle.compareUp() end

---@return boolean
function turtle.detectUp() end

---@return ...([true,ccTweaked.Block]|[false,string])
function turtle.inspectUp() end

---@param side? 'left'|'right'
---@return ...([true]|[false,string])
function turtle.digDown(side) end

---@param side? 'left'|'right'
---@return ...([true]|[false,string])
function turtle.attackDown(side) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.dropDown(count) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.suckDown(count) end

---@param text? string
---@return ...([true]|[false,string])
function turtle.placeDown(text) end

---@return boolean
function turtle.compareDown() end

---@return boolean
function turtle.detectDown() end

---@return ...([true,ccTweaked.Block]|[false,string])
function turtle.inspectDown() end

---@return ...([true]|[false,string])
function turtle.forward() end

---@return ...([true]|[false,string])
function turtle.back() end

---@return ...([true]|[false,string])
function turtle.up() end

---@return ...([true]|[false,string])
function turtle.down() end

---@return ...([true]|[false,string])
function turtle.turnLeft() end

---@return ...([true]|[false,string])
function turtle.turnRight() end

---@return ...([true]|[false,string])
function turtle.equipLeft() end

---@return ...([true]|[false,string])
function turtle.equipRight() end

---@param limit? integer
---@return ...([true]|[false,string])
function turtle.craft(limit) end

---@param slot integer
---@param count? integer
---@return ...([true]|[false,string])
function turtle.transferTo(slot, count) end

---@param count? integer
---@return ...([true]|[false,string])
function turtle.refuel(count) end

pocket = {}

---@return ...([true]|[false,string])
function pocket.equipBack() end

---@return ...([true]|[false,string])
function pocket.equipTop() end

---@return ...([true]|[false,string])
function pocket.unequipBack() end

---@return ...([true]|[false,string])
function pocket.unequipTop() end

commands = {}

---@param command string
---@return boolean,string[],integer?
function commands.exec(command) end

---@param command string
---@return integer
function commands.execAsync(command) end

---@param ... string
---@return string[]
function commands.list(...) end

---@return string
function commands.getDimension() end

---@return integer,integer,integer
function commands.getBlockPosition() end

---@param x integer
---@param y integer
---@param z integer
---@param dimension? string
---@return ccTweaked.Block
function commands.getBlockInfo(x, y, z, dimension) end

---@param minX integer
---@param minY integer
---@param minZ integer
---@param maxX integer
---@param maxY integer
---@param maxZ integer
---@param dimension? string
---@return ccTweaked.Block[]
function commands.getBlockInfos(minX, minY, minZ, maxX, maxY, maxZ, dimension) end

---@param selector string
---@return table[]
function commands.getEntities(selector) end

---@type table<string, function>
commands.async = {}

---@type table
commands.native = {}

---@type table
turtle.native = {}
