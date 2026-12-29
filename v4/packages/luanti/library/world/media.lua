---@meta

---@class core.SoundParams
---@field gain? number
---@field pitch? number
---@field fade? number
---@field start_time? number
---@field pos? core.Position
---@field object? ObjectRef
---@field to_player? string
---@field exclude_player? string
---@field max_hear_distance? number
---@field loop? boolean

---@class core.ParticleTexture
---@field name string
---@field alpha? number|table
---@field scale? core.Position2D|table
---@field blend? 'alpha'|'add'|'sub'|'screen'|'clip'
---@field animation? core.TileAnimation

---@class core.Particle
---@field pos core.Position
---@field velocity? core.Position
---@field acceleration? core.Position
---@field expirationtime? number
---@field size? number
---@field collisiondetection? boolean
---@field collision_removal? boolean
---@field object_collision? boolean
---@field vertical? boolean
---@field texture? string|core.ParticleTexture
---@field playername? string
---@field animation? core.TileAnimation
---@field glow? number
---@field node? core.NodeSpec
---@field node_tile? number
---@field drag? core.Position
---@field jitter? table
---@field bounce? number

---@class core.ParticleSpawner
---@field amount? number
---@field time? number
---@field minpos? core.Position
---@field maxpos? core.Position
---@field minvel? core.Position
---@field maxvel? core.Position
---@field minacc? core.Position
---@field maxacc? core.Position
---@field minexptime? number
---@field maxexptime? number
---@field minsize? number
---@field maxsize? number
---@field pos? table
---@field vel? table
---@field acc? table
---@field exptime? number|table
---@field size? number|table
---@field collisiondetection? boolean
---@field collision_removal? boolean
---@field object_collision? boolean
---@field attached? ObjectRef
---@field vertical? boolean
---@field texture? string|core.ParticleTexture
---@field texpool? (string|core.ParticleTexture)[]
---@field playername? string
---@field animation? core.TileAnimation
---@field glow? number
---@field node? core.NodeSpec
---@field node_tile? number
---@field drag? table
---@field jitter? table
---@field bounce? number|table
---@field attract? table
---@field radius? table

---@overload fun(spec:core.Sound,params:core.SoundParams|nil,ephemeral:true):nil
---@param spec core.Sound
---@param params? core.SoundParams
---@param ephemeral? boolean
---@return number?
function core.sound_play(spec, params, ephemeral) end

---@param handle number
function core.sound_stop(handle) end

---@param handle number
---@param step number
---@param gain number
function core.sound_fade(handle, step, gain) end

---@param definition core.Particle
function core.add_particle(definition) end

---@param definition core.ParticleSpawner
---@return number
function core.add_particlespawner(definition) end

---@param id number
---@param player? string
function core.delete_particlespawner(id, player) end
