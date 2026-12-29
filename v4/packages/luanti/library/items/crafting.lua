---@meta

---@class core.Recipe
---@field type? 'normal'|'shapeless'|'toolrepair'|'cooking'|'fuel'
---@field output? string
---@field recipe? string|string[]|string[][]
---@field cooktime? number
---@field burntime? number
---@field additional_wear? number
---@field replacements? string[][]

---@class core.CraftInput
---@field method 'normal'|'cooking'|'fuel'
---@field width number
---@field items core.Item[]

---@class core.CraftResult
---@field item ItemStack
---@field time number
---@field replacements ItemStack[]

---@class core.CraftRecipe
---@field method string
---@field width number
---@field items string[]
---@field output string

---@class core.DigParams
---@field diggable boolean
---@field time number
---@field wear number
---@field main_group string

---@class core.HitParams
---@field hp number
---@field wear number

---@param recipe core.Recipe
function core.register_craft(recipe) end

---@param recipe core.Recipe
---@return boolean
function core.clear_craft(recipe) end

---@param input core.CraftInput
---@return core.CraftResult,core.CraftInput
function core.get_craft_result(input) end

---@param output string
---@return core.CraftRecipe
function core.get_craft_recipe(output) end

---@param output string
---@return core.CraftRecipe[]?
function core.get_all_craft_recipes(output) end

---@param groups core.Groups
---@param capabilities core.ToolCapabilities
---@param wear? number
---@return core.DigParams
function core.get_dig_params(groups, capabilities, wear) end

---@param groups core.Groups
---@param capabilities core.ToolCapabilities
---@param elapsed? number
---@param wear? number
---@return core.HitParams
function core.get_hit_params(groups, capabilities, elapsed, wear) end

---@param node core.NodeSpec|string
---@param toolname? string
---@param tool? ItemStack
---@param digger? ObjectRef
---@param pos? core.Position
---@return string[]
function core.get_node_drops(node, toolname, tool, digger, pos) end

---@param pos core.Position
---@param drops core.Item[]
---@param digger? ObjectRef
function core.handle_node_drops(pos, drops, digger) end

---@param item core.Item
---@param paletteIndex number
---@return string
function core.itemstring_with_palette(item, paletteIndex) end

---@param item core.Item
---@param color string
---@return string
function core.itemstring_with_color(item, color) end

---@param stack ItemStack
---@param placer ObjectRef?
---@param pointed core.PointedThing
---@param param2? number
---@param preventAfterPlace? boolean
---@return ItemStack,vector.Vector?
function core.item_place_node(stack, placer, pointed, param2, preventAfterPlace) end

---@param stack ItemStack
---@param placer ObjectRef?
---@param pointed core.PointedThing
---@return ItemStack
function core.item_place_object(stack, placer, pointed) end

---@param stack ItemStack
---@param placer ObjectRef?
---@param pointed core.PointedThing
---@param param2? number
---@return ItemStack,vector.Vector?
function core.item_place(stack, placer, pointed, param2) end

---@param stack ItemStack
---@param picker ObjectRef
---@param pointed core.PointedThing
---@param elapsed number
---@param ... any
---@return ItemStack?
function core.item_pickup(stack, picker, pointed, elapsed, ...) end

---@param stack ItemStack
---@param user ObjectRef
---@return ItemStack
function core.item_secondary_use(stack, user) end

---@param stack ItemStack
---@param dropper ObjectRef?
---@param pos core.Position
---@return ItemStack,ObjectRef?
function core.item_drop(stack, dropper, pos) end

---@param hp number
---@param replacement? core.Item
---@return core.ItemUse
function core.item_eat(hp, replacement) end

---@param hp number
---@param replacement core.Item?
---@param stack ItemStack
---@param user ObjectRef
---@param pointed core.PointedThing
---@return ItemStack?
function core.do_item_eat(hp, replacement, stack, user, pointed) end

---@param pos core.Position
---@param node core.NodeSpec
---@param puncher ObjectRef?
---@param pointed? core.PointedThing
function core.node_punch(pos, node, puncher, pointed) end

---@param pos core.Position
---@param node core.NodeSpec
---@param digger ObjectRef?
---@return boolean
function core.node_dig(pos, node, digger) end

---@param name string
---@param group string
---@return number
function core.get_item_group(name, group) end

---@param top string
---@param left? string
---@param right? string
---@return string
function core.inventorycube(top, left, right) end
