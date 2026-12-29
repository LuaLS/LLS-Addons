---@meta

surface = {}

---@overload fun(color: Color)
---@param r number
---@param g number
---@param b number
---@param a? number
function surface.SetDrawColor(r, g, b, a) end

---@overload fun(color: Color)
---@param r number
---@param g number
---@param b number
---@param a? number
function surface.SetTextColor(r, g, b, a) end

---@return Color
function surface.GetDrawColor() end

---@return Color
function surface.GetTextColor() end

---@param font string
function surface.SetFont(font) end

---@param name string
---@param settings table
function surface.CreateFont(name, settings) end

---@param x number
---@param y number
function surface.SetTextPos(x, y) end

---@return number
---@return number
function surface.GetTextPos() end

---@param text string|number
function surface.DrawText(text) end

---@param text string
---@return number
---@return number
function surface.GetTextSize(text) end

---@param x number
---@param y number
---@param width number
---@param height number
function surface.DrawRect(x, y, width, height) end

---@param x number
---@param y number
---@param width number
---@param height number
function surface.DrawTexturedRect(x, y, width, height) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param thickness? number
function surface.DrawOutlinedRect(x, y, width, height, thickness) end

---@param startX number
---@param startY number
---@param endX number
---@param endY number
function surface.DrawLine(startX, startY, endX, endY) end

---@overload fun(centerX: number, centerY: number, radius: number, color: Color)
---@param centerX number
---@param centerY number
---@param radius number
---@param r number
---@param g number
---@param b number
---@param a? number
function surface.DrawCircle(centerX, centerY, radius, r, g, b, a) end

---@param vertices table[]
function surface.DrawPoly(vertices) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param rotation number
function surface.DrawTexturedRectRotated(x, y, width, height, rotation) end

---@param x number
---@param y number
---@param width number
---@param height number
---@param u0 number
---@param v0 number
---@param u1 number
---@param v1 number
function surface.DrawTexturedRectUV(x, y, width, height, u0, v0, u1, v1) end

---@param material IMaterial
function surface.SetMaterial(material) end

---@param texture number
function surface.SetTexture(texture) end

---@param path string
---@return number
function surface.GetTextureID(path) end

---@param texture number
---@return number
---@return number
function surface.GetTextureSize(texture) end

---@param sound string
function surface.PlaySound(sound) end

---@param multiplier number
function surface.SetAlphaMultiplier(multiplier) end

---@return number
function surface.GetAlphaMultiplier() end

---@return number
function surface.ScreenWidth() end

---@return number
function surface.ScreenHeight() end

---@param disable boolean
---@return boolean
function surface.DisableClipping(disable) end

draw = {}

---@param text string|number
---@param font? string
---@param x? number
---@param y? number
---@param color? Color
---@param alignX? number
---@param alignY? number
---@return number
---@return number
function draw.SimpleText(text, font, x, y, color, alignX, alignY) end

---@param text string|number
---@param font string
---@param x number
---@param y number
---@param color Color
---@param alignX number
---@param alignY number
---@param outlineWidth number
---@param outlineColor Color
---@return number
---@return number
function draw.SimpleTextOutlined(text, font, x, y, color, alignX, alignY, outlineWidth, outlineColor) end

---@param text string|number
---@param font? string
---@param x? number
---@param y? number
---@param color? Color
---@param alignX? number
function draw.DrawText(text, font, x, y, color, alignX) end

---@param settings table
function draw.Text(settings) end

---@param settings table
---@param shadowDistance number
function draw.TextShadow(settings, shadowDistance) end

---@param radius number
---@param x number
---@param y number
---@param width number
---@param height number
---@param color Color
function draw.RoundedBox(radius, x, y, width, height, color) end

---@param radius number
---@param x number
---@param y number
---@param width number
---@param height number
---@param color Color
---@param topLeft boolean
---@param topRight boolean
---@param bottomLeft boolean
---@param bottomRight boolean
function draw.RoundedBoxEx(radius, x, y, width, height, color, topLeft, topRight, bottomLeft, bottomRight) end

function draw.NoTexture() end

---@param border number
---@param x number
---@param y number
---@param text string
---@param font string
---@param boxColor Color
---@param textColor Color
---@return number
---@return number
function draw.WordBox(border, x, y, text, font, boxColor, textColor) end

---@param font string
---@return number
function draw.GetFontHeight(font) end

halo = {}

---@param entities Entity[]
---@param color Color
---@param blurX? number
---@param blurY? number
---@param passes? number
---@param additive? boolean
---@param ignoreZ? boolean
function halo.Add(entities, color, blurX, blurY, passes, additive, ignoreZ) end

---@return Entity?
function halo.RenderedEntity() end

cam = {}

---@param settings table
function cam.Start(settings) end

function cam.End() end

function cam.Start2D() end

function cam.End2D() end

function cam.End3D() end

function cam.End3D2D() end

function cam.EndOrtho() end

function cam.PopModelMatrix() end

---@param position? Vector
---@param angles? Angle
---@param fov? number
---@param x? number
---@param y? number
---@param width? number
---@param height? number
---@param nearZ? number
---@param farZ? number
function cam.Start3D(position, angles, fov, x, y, width, height, nearZ, farZ) end

---@param position Vector
---@param angles Angle
---@param scale number
function cam.Start3D2D(position, angles, scale) end

---@param left number
---@param top number
---@param right number
---@param bottom number
---@param nearZ number
---@param farZ number
function cam.StartOrtho(left, top, right, bottom, nearZ, farZ) end

---@param matrix VMatrix
---@param multiply? boolean
function cam.PushModelMatrix(matrix, multiply) end

---@param ignore boolean
function cam.IgnoreZ(ignore) end

---@return number
function ScrW() end

---@return number
function ScrH() end

---@param size number
---@return number
function ScreenScale(size) end

---@return Vector
function EyePos() end

---@return Vector
function EyeVector() end

---@return Angle
function EyeAngles() end
