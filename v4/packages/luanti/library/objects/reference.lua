---@meta

---@class ObjectRef
local Object = {}

---@return boolean
function Object:is_valid() end

---@return vector.Vector
function Object:get_pos() end

---@param pos core.Position
function Object:set_pos(pos) end

---@param offset core.Position
function Object:add_pos(offset) end

---@return vector.Vector
function Object:get_velocity() end

---@param delta core.Position
function Object:add_velocity(delta) end

---@param pos core.Position
---@param continuous? boolean
function Object:move_to(pos, continuous) end

---@param puncher ObjectRef?
---@param elapsed? number
---@param tool? core.ToolCapabilities
---@param direction? core.Position
---@return number
function Object:punch(puncher, elapsed, tool, direction) end

---@param clicker ObjectRef
function Object:right_click(clicker) end

---@return number
function Object:get_hp() end

---@param hp number
---@param reason? core.HPChangeReason
function Object:set_hp(hp, reason) end

---@return InvRef?
function Object:get_inventory() end

---@return string
function Object:get_wield_list() end

---@return number
function Object:get_wield_index() end

---@return ItemStack
function Object:get_wielded_item() end

---@param item core.Item
---@param skipAnimation? boolean
---@return boolean
function Object:set_wielded_item(item, skipAnimation) end

---@return core.Groups
function Object:get_armor_groups() end

---@param groups core.Groups
function Object:set_armor_groups(groups) end

---@param parent ObjectRef
---@param bone? string
---@param position? core.Position
---@param rotation? core.Position
---@param forcedVisible? boolean
function Object:set_attach(parent, bone, position, rotation, forcedVisible) end

---@return ...([ObjectRef,string,vector.Vector,vector.Vector,boolean]|[nil,nil,nil,nil,nil])
function Object:get_attach() end

---@return ObjectRef[]
function Object:get_children() end

function Object:set_detach() end

---@deprecated
---@param bone? string
---@param position? core.Position
---@param rotation? core.Position
function Object:set_bone_position(bone, position, rotation) end

---@deprecated
---@param bone string
---@return vector.Vector,vector.Vector
function Object:get_bone_position(bone) end

---@param bone string
---@param override? core.BoneOverride
function Object:set_bone_override(bone, override) end

---@param bone string
---@return core.BoneOverride
function Object:get_bone_override(bone) end

---@return table<string,core.BoneOverride>
function Object:get_bone_overrides() end

---@param properties core.ObjectProperties
function Object:set_properties(properties) end

---@return core.ObjectProperties
function Object:get_properties() end

---@param observers table<string,boolean>?
function Object:set_observers(observers) end

---@return table<string,boolean>?
function Object:get_observers() end

---@return table<string,boolean>
function Object:get_effective_observers() end

---@return boolean
function Object:is_player() end

---@return core.Nametag
function Object:get_nametag_attributes() end

---@param attributes core.Nametag
function Object:set_nametag_attributes(attributes) end

---@return string
function Object:get_guid() end

---@param range core.Position2D
---@param speed? number
---@param blend? number
---@param loop? boolean
function Object:set_animation(range, speed, blend, loop) end

---@return vector2.Vector,number,number,boolean
function Object:get_animation() end

---@param speed number
---@return boolean
function Object:set_animation_frame_speed(speed) end

---@param track number|string
---@param animation? table
function Object:play_animation(track, animation) end

---@param track number|string
---@param update table
function Object:update_animation(track, update) end

---@param track? number|string
function Object:stop_animation(track) end

---@return table
function Object:get_animations() end

function Object:remove() end

---@param velocity core.Position
function Object:set_velocity(velocity) end

---@param acceleration core.Position
function Object:set_acceleration(acceleration) end

---@return vector.Vector
function Object:get_acceleration() end

---@param rotation core.Position
function Object:set_rotation(rotation) end

---@return vector.Vector
function Object:get_rotation() end

---@param yaw number
function Object:set_yaw(yaw) end

---@return number
function Object:get_yaw() end

---@param modifier string
function Object:set_texture_mod(modifier) end

---@return string
function Object:get_texture_mod() end

---@param start? core.Position2D
---@param frames? number
---@param frameLength? number
---@param byCamera? boolean
function Object:set_sprite(start, frames, frameLength, byCamera) end

---@return core.LuaEntity?
function Object:get_luaentity() end

---@deprecated
---@return string
function Object:get_entity_name() end

---@return string
function Object:get_player_name() end

---@deprecated
---@return vector.Vector
function Object:get_player_velocity() end

---@deprecated
---@param velocity core.Position
function Object:add_player_velocity(velocity) end

---@return vector.Vector
function Object:get_look_dir() end

---@return number
function Object:get_look_vertical() end

---@return number
function Object:get_look_horizontal() end

---@param radians number
function Object:set_look_vertical(radians) end

---@param radians number
function Object:set_look_horizontal(radians) end

---@deprecated
---@return number
function Object:get_look_pitch() end

---@deprecated
---@return number
function Object:get_look_yaw() end

---@deprecated
---@param radians number
function Object:set_look_pitch(radians) end

---@deprecated
---@param radians number
function Object:set_look_yaw(radians) end

---@return number
function Object:get_breath() end

---@param value number
function Object:set_breath(value) end

---@param fov number
---@param multiplier? boolean
---@param transition? number
function Object:set_fov(fov, multiplier, transition) end

---@return number,boolean,number
function Object:get_fov() end

---@deprecated
---@param key string
---@param value string?
function Object:set_attribute(key, value) end

---@deprecated
---@param key string
---@return string?
function Object:get_attribute(key) end

---@return PlayerMetaRef
function Object:get_meta() end

---@param formspec string
function Object:set_inventory_formspec(formspec) end

---@return string
function Object:get_inventory_formspec() end

---@param formspec string
function Object:set_formspec_prepend(formspec) end

---@return string
function Object:get_formspec_prepend() end

---@return core.PlayerControl
function Object:get_player_control() end

---@return number
function Object:get_player_control_bits() end

---@param override core.PhysicsOverride
function Object:set_physics_override(override) end

---@return core.PhysicsOverride
function Object:get_physics_override() end

---@param definition core.HudDef
---@return number
function Object:hud_add(definition) end

---@param id number
---@return boolean?
function Object:hud_remove(id) end

---@param id number
---@param property string
---@param value any
---@return boolean?
function Object:hud_change(id, property, value) end

---@param id number
---@return core.HudDef?
function Object:hud_get(id) end

---@return table<number,core.HudDef>
function Object:hud_get_all() end

---@param flags core.HudFlags
function Object:hud_set_flags(flags) end

---@return core.HudFlags
function Object:hud_get_flags() end

---@param count number
---@return boolean
function Object:hud_set_hotbar_itemcount(count) end

---@return number
function Object:hud_get_hotbar_itemcount() end

---@param texture string
function Object:hud_set_hotbar_image(texture) end

---@return string
function Object:hud_get_hotbar_image() end

---@param texture string
function Object:hud_set_hotbar_selected_image(texture) end

---@return string
function Object:hud_get_hotbar_selected_image() end

---@param modes table[]
---@param selected number
function Object:set_minimap_modes(modes, selected) end

---@overload fun(color:core.Color, skyType:string, textures:string[], clouds?:boolean)
---@param settings core.Sky
function Object:set_sky(settings) end

---@overload fun(asTable:true):core.Sky
---@param asTable? false
---@return core.Color,string,string[],boolean
function Object:get_sky(asTable) end

---@return table<string,core.Color>
function Object:get_sky_color() end

---@param settings core.CelestialBody
function Object:set_sun(settings) end

---@return core.CelestialBody
function Object:get_sun() end

---@param settings core.CelestialBody
function Object:set_moon(settings) end

---@return core.CelestialBody
function Object:get_moon() end

---@param settings core.Stars
function Object:set_stars(settings) end

---@return core.Stars
function Object:get_stars() end

---@param settings core.Clouds
function Object:set_clouds(settings) end

---@return core.Clouds
function Object:get_clouds() end

---@param ratio number?
function Object:override_day_night_ratio(ratio) end

---@return number?
function Object:get_day_night_ratio() end

---@param idle core.Position2D
---@param walk core.Position2D
---@param dig core.Position2D
---@param walkDig core.Position2D
---@param frameSpeed number
function Object:set_local_animation(idle, walk, dig, walkDig, frameSpeed) end

---@return vector2.Vector,vector2.Vector,vector2.Vector,vector2.Vector,number
function Object:get_local_animation() end

---@param firstPerson? core.Position
---@param thirdBack? core.Position
---@param thirdFront? core.Position
function Object:set_eye_offset(firstPerson, thirdBack, thirdFront) end

---@return vector.Vector,vector.Vector,vector.Vector
function Object:get_eye_offset() end

---@param params table
function Object:set_camera(params) end

---@return table
function Object:get_camera() end

---@param block core.Position
---@return boolean
function Object:send_mapblock(block) end

---@param settings table
function Object:set_lighting(settings) end

---@return table
function Object:get_lighting() end

---@return boolean
function Object:respawn() end

---@return table<string,boolean>
function Object:get_flags() end

---@param flags table<string,boolean>
function Object:set_flags(flags) end


---@class Player: ObjectRef
local PlayerRef = {}

---@return InvRef
function PlayerRef:get_inventory() end
