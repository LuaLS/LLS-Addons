---@meta

---@class IMaterial
local IMaterial = {}

---@return string
function IMaterial:GetName() end

---@return string
function IMaterial:GetShader() end

---@return table
function IMaterial:GetKeyValues() end

---@param key string
---@return string?
function IMaterial:GetString(key) end

---@param key string
---@return number?
function IMaterial:GetFloat(key) end

---@param key string
---@return number?
function IMaterial:GetInt(key) end

---@param key string
---@return Vector?
function IMaterial:GetVector(key) end

---@param key string
---@return VMatrix?
function IMaterial:GetMatrix(key) end

---@param key string
---@return ITexture?
function IMaterial:GetTexture(key) end

---@param key string
---@return Vector?
function IMaterial:GetVectorLinear(key) end

---@param key string
---@param value string
function IMaterial:SetString(key, value) end

---@param key string
---@param value number
function IMaterial:SetFloat(key, value) end

---@param key string
---@param value number
function IMaterial:SetInt(key, value) end

---@param key string
---@param value Vector
function IMaterial:SetVector(key, value) end

---@param key string
---@param x number
---@param y number
---@param z number
---@param w number
function IMaterial:SetVector4D(key, x, y, z, w) end

---@param key string
---@param value VMatrix
function IMaterial:SetMatrix(key, value) end

---@param key string
---@param value ITexture|string
function IMaterial:SetTexture(key, value) end

---@param name string
function IMaterial:SetShader(name) end

---@param key string
function IMaterial:SetUndefined(key) end

---@param x number
---@param y number
---@return Color
function IMaterial:GetColor(x, y) end

---@return number
function IMaterial:Width() end

---@return number
function IMaterial:Height() end

---@return boolean
function IMaterial:IsError() end

function IMaterial:Recompute() end

---@class ITexture
local ITexture = {}

---@return string
function ITexture:GetName() end

---@return number
function ITexture:Width() end

---@return number
function ITexture:Height() end

---@return number
function ITexture:GetMappingWidth() end

---@return number
function ITexture:GetMappingHeight() end

---@return number
function ITexture:GetNumAnimationFrames() end

---@return boolean
function ITexture:IsError() end

function ITexture:Download() end

---@class IMesh
local IMesh = {}

---@param vertices table[]
function IMesh:BuildFromTriangles(vertices) end

function IMesh:Draw() end

function IMesh:Destroy() end

---@return boolean
function IMesh:IsValid() end

---@class CSoundPatch
local CSoundPatch = {}

function CSoundPatch:Play() end

function CSoundPatch:Stop() end

---@param volume number
---@param pitch number
function CSoundPatch:PlayEx(volume, pitch) end

---@param pitch number
---@param duration? number
function CSoundPatch:ChangePitch(pitch, duration) end

---@param volume number
---@param duration? number
function CSoundPatch:ChangeVolume(volume, duration) end

---@param duration number
function CSoundPatch:FadeOut(duration) end

---@param level number
function CSoundPatch:SetSoundLevel(level) end

---@param effect number
function CSoundPatch:SetDSP(effect) end

---@return boolean
function CSoundPatch:IsPlaying() end

---@return number
function CSoundPatch:GetPitch() end

---@return number
function CSoundPatch:GetVolume() end

---@return number
function CSoundPatch:GetSoundLevel() end

---@class ProjectedTexture
local ProjectedTextureMeta = {}

---@param pos Vector
function ProjectedTextureMeta:SetPos(pos) end

---@return Vector
function ProjectedTextureMeta:GetPos() end

---@param ang Angle
function ProjectedTextureMeta:SetAngles(ang) end

---@return Angle
function ProjectedTextureMeta:GetAngles() end

---@param color Color
function ProjectedTextureMeta:SetColor(color) end

---@return Color
function ProjectedTextureMeta:GetColor() end

---@param name string
function ProjectedTextureMeta:SetTexture(name) end

---@param value number
function ProjectedTextureMeta:SetBrightness(value) end

---@param value number
function ProjectedTextureMeta:SetFOV(value) end

---@param value number
function ProjectedTextureMeta:SetHorizontalFOV(value) end

---@param value number
function ProjectedTextureMeta:SetVerticalFOV(value) end

---@param value number
function ProjectedTextureMeta:SetNearZ(value) end

---@param value number
function ProjectedTextureMeta:SetFarZ(value) end

---@param value number
function ProjectedTextureMeta:SetTextureFrame(value) end

---@param value number
function ProjectedTextureMeta:SetShadowDepthBias(value) end

---@param value number
function ProjectedTextureMeta:SetShadowFilter(value) end

---@param value number
function ProjectedTextureMeta:SetShadowSlopeScaleDepthBias(value) end

---@return number
function ProjectedTextureMeta:GetBrightness() end

---@return number
function ProjectedTextureMeta:GetFOV() end

---@return number
function ProjectedTextureMeta:GetHorizontalFOV() end

---@return number
function ProjectedTextureMeta:GetVerticalFOV() end

---@return number
function ProjectedTextureMeta:GetNearZ() end

---@return number
function ProjectedTextureMeta:GetFarZ() end

---@return number
function ProjectedTextureMeta:GetTextureFrame() end

---@param enabled boolean
function ProjectedTextureMeta:SetEnableShadows(enabled) end

---@param enabled boolean
function ProjectedTextureMeta:SetLightWorld(enabled) end

---@param enabled boolean
function ProjectedTextureMeta:SetNoCull(enabled) end

---@return boolean
function ProjectedTextureMeta:GetEnableShadows() end

---@return boolean
function ProjectedTextureMeta:GetLightWorld() end

---@return boolean
function ProjectedTextureMeta:IsValid() end

---@param enabled boolean
---@param left? number
---@param top? number
---@param right? number
---@param bottom? number
function ProjectedTextureMeta:SetOrthographic(enabled, left, top, right, bottom) end

---@param target Entity
function ProjectedTextureMeta:SetTargetEntity(target) end

function ProjectedTextureMeta:Update() end

function ProjectedTextureMeta:Remove() end

---@param name string
---@param shader string
---@param parameters table
---@return IMaterial
function CreateMaterial(name, shader, parameters) end

---@param name string
---@param width number
---@param height number
---@param additive? boolean
---@return ITexture
function GetRenderTarget(name, width, height, additive) end

---@param name string
---@param width number
---@param height number
---@param sizeMode number
---@param depthMode number
---@param textureFlags number
---@param renderTargetFlags number
---@param imageFormat number
---@return ITexture
function GetRenderTargetEx(name, width, height, sizeMode, depthMode, textureFlags, renderTargetFlags, imageFormat) end

---@param material? IMaterial
---@return IMesh
function Mesh(material) end

---@return ProjectedTexture
function ProjectedTexture() end

---@param entity Entity
---@param sound string
---@param filter? any
---@return CSoundPatch?
function CreateSound(entity, sound, filter) end

mesh = {}

---@overload fun(target: IMesh, primitiveType: number, primitiveCount: number)
---@param primitiveType number
---@param primitiveCount number
function mesh.Begin(primitiveType, primitiveCount) end

---@param vector Vector
function mesh.Position(vector) end

---@param vector Vector
function mesh.Normal(vector) end

---@param vector Vector
function mesh.TangentS(vector) end

---@param vector Vector
function mesh.TangentT(vector) end

---@param r number
---@param g number
---@param b number
---@param a number
function mesh.Color(r, g, b, a) end

---@param stage number
---@param u number
---@param v number
function mesh.TexCoord(stage, u, v) end

function mesh.AdvanceVertex() end

function mesh.End() end

---@param v1 Vector
---@param v2 Vector
---@param v3 Vector
---@param v4 Vector
---@param color? Color
function mesh.Quad(v1, v2, v3, v4, color) end

---@param position Vector
---@param normal Vector
---@param width number
---@param height number
---@param color Color
---@param rotation? number
function mesh.QuadEasy(position, normal, width, height, color, rotation) end
