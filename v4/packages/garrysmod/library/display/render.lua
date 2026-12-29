---@meta

render = {}

---@param options { format: string, x: number, y: number, w: number, h: number, quality?: number, alpha?: boolean }
---@return string?
function render.Capture(options) end

function render.CapturePixels() end

---@param x number
---@param y number
---@return number
---@return number
---@return number
---@return number
---@return number
function render.ReadPixel(x, y) end

---@param material IMaterial
function render.SetMaterial(material) end

function render.SetColorMaterial() end

function render.SetColorMaterialIgnoreZ() end

---@param start Vector
---@param finish Vector
---@param color? Color
---@param writeZ? boolean
function render.DrawLine(start, finish, color, writeZ) end

---@param start Vector
---@param finish Vector
---@param width number
---@param textureStart number
---@param textureEnd number
---@param color? Color
function render.DrawBeam(start, finish, width, textureStart, textureEnd, color) end

---@param count number
function render.StartBeam(count) end

---@param position Vector
---@param width number
---@param textureCoordinate number
---@param color Color
function render.AddBeam(position, width, textureCoordinate, color) end

function render.EndBeam() end

---@param position Vector
---@param width number
---@param height number
---@param color? Color
function render.DrawSprite(position, width, height, color) end

---@param a Vector
---@param b Vector
---@param c Vector
---@param d Vector
---@param color? Color
function render.DrawQuad(a, b, c, d, color) end

---@param position Vector
---@param normal Vector
---@param width number
---@param height number
---@param color? Color
---@param rotation? number
function render.DrawQuadEasy(position, normal, width, height, color, rotation) end

---@param position Vector
---@param radius number
---@param longitudeSteps number
---@param latitudeSteps number
---@param color? Color
function render.DrawSphere(position, radius, longitudeSteps, latitudeSteps, color) end

---@param position Vector
---@param radius number
---@param longitudeSteps number
---@param latitudeSteps number
---@param color? Color
---@param writeZ? boolean
function render.DrawWireframeSphere(position, radius, longitudeSteps, latitudeSteps, color, writeZ) end

---@param position Vector
---@param angles Angle
---@param mins Vector
---@param maxs Vector
---@param color? Color
---@param writeZ? boolean
function render.DrawBox(position, angles, mins, maxs, color, writeZ) end

---@param position Vector
---@param angles Angle
---@param mins Vector
---@param maxs Vector
---@param color? Color
---@param writeZ? boolean
function render.DrawWireframeBox(position, angles, mins, maxs, color, writeZ) end

---@param applyOffsets? boolean
function render.DrawScreenQuad(applyOffsets) end

---@param x number
---@param y number
---@param width number
---@param height number
function render.DrawScreenQuadEx(x, y, width, height) end

---@param texture ITexture
function render.DrawTextureToScreen(texture) end

---@param texture ITexture
---@param x number
---@param y number
---@param width number
---@param height number
function render.DrawTextureToScreenRect(texture, x, y, width, height) end

---@param material IMaterial
---@param x number
---@param y number
---@param width number
---@param height number
---@param srcX number
---@param srcY number
---@param srcX2 number
---@param srcY2 number
---@param textureWidth number
---@param textureHeight number
function render.DrawScreenSpaceRectangle(material, x, y, width, height, srcX, srcY, srcX2, srcY2, textureWidth, textureHeight) end

---@param view? table
function render.RenderView(view) end

---@param callback function
function render.RenderFlashlights(callback) end

---@param target ITexture
---@param x? number
---@param y? number
---@param width? number
---@param height? number
function render.PushRenderTarget(target, x, y, width, height) end

function render.PopRenderTarget() end

---@return ITexture?
function render.GetRenderTarget() end

---@param target? ITexture
function render.SetRenderTarget(target) end

---@param texture ITexture
function render.CopyRenderTargetToTexture(texture) end

---@param source ITexture
---@param destination ITexture
function render.CopyTexture(source, destination) end

---@param index? number
---@return ITexture
function render.GetScreenEffectTexture(index) end

---@param index? number
function render.UpdateScreenEffectTexture(index) end

---@return ITexture
function render.GetResolvedFullFrameDepth() end

---@return ITexture
function render.GetBloomTex0() end

---@return ITexture
function render.GetBloomTex1() end

---@param target ITexture
---@param blurX number
---@param blurY number
---@param passes number
function render.BlurRenderTarget(target, blurX, blurY, passes) end

---@param x number
---@param y number
---@param width number
---@param height number
function render.SetViewPort(x, y, width, height) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param enabled boolean
function render.SetScissorRect(x1, y1, x2, y2, enabled) end

---@param r number
---@param g number
---@param b number
---@param a number
---@param clearDepth? boolean
---@param clearStencil? boolean
function render.Clear(r, g, b, a, clearDepth, clearStencil) end

---@param clearStencil? boolean
function render.ClearDepth(clearStencil) end

function render.ClearStencil() end

---@param r number
---@param g number
---@param b number
---@param a number
---@param depth boolean
function render.ClearBuffersObeyStencil(r, g, b, a, depth) end

---@param enabled boolean
function render.SetStencilEnable(enabled) end

---@param value number
function render.SetStencilWriteMask(value) end

---@param value number
function render.SetStencilTestMask(value) end

---@param value number
function render.SetStencilReferenceValue(value) end

---@param value number
function render.SetStencilCompareFunction(value) end

---@param value number
function render.SetStencilFailOperation(value) end

---@param value number
function render.SetStencilPassOperation(value) end

---@param value number
function render.SetStencilZFailOperation(value) end

---@param alpha number
function render.SetBlend(alpha) end

---@return number
function render.GetBlend() end

---@param r number
---@param g number
---@param b number
function render.SetColorModulation(r, g, b) end

---@return number
---@return number
---@return number
function render.GetColorModulation() end

---@param position Vector
function render.SetLightingOrigin(position) end

---@param position Vector
---@return Vector
function render.GetLightColor(position) end

---@return Vector
function render.GetAmbientLightColor() end

---@param position Vector
---@param normal Vector
---@return Vector
function render.ComputeLighting(position, normal) end

---@param position Vector
---@param normal Vector
---@return Vector
function render.ComputeDynamicLighting(position, normal) end

---@param r number
---@param g number
---@param b number
function render.ResetModelLighting(r, g, b) end

---@param direction number
---@param r number
---@param g number
---@param b number
function render.SetModelLighting(direction, r, g, b) end

---@param lights table[]
function render.SetLocalModelLights(lights) end

---@param suppress boolean
function render.SuppressEngineLighting(suppress) end

---@param material? IMaterial
function render.MaterialOverride(material) end

---@param index number
---@param material? IMaterial
function render.MaterialOverrideByIndex(index, material) end

---@param material? IMaterial
function render.ModelMaterialOverride(material) end

---@param enabled boolean
---@param value? boolean
function render.OverrideDepthEnable(enabled, value) end

---@param enabled boolean
---@param value? boolean
function render.OverrideColorWriteEnable(enabled, value) end

---@param enabled boolean
---@param value? boolean
function render.OverrideAlphaWriteEnable(enabled, value) end

---@param enabled boolean
---@param src? number
---@param dest? number
---@param operation? number
---@param srcAlpha? number
---@param destAlpha? number
---@param operationAlpha? number
function render.OverrideBlend(enabled, src, dest, operation, srcAlpha, destAlpha, operationAlpha) end

---@param mode number
function render.CullMode(mode) end

---@param mode number
function render.FogMode(mode) end

---@param r number
---@param g number
---@param b number
function render.FogColor(r, g, b) end

---@param value number
function render.FogStart(value) end

---@param value number
function render.FogEnd(value) end

---@param value number
function render.FogMaxDensity(value) end

---@param value number
function render.FogZ(value) end

---@param min number
---@param max number
function render.DepthRange(min, max) end

---@param enabled boolean
function render.SetWriteDepthToDestAlpha(enabled) end

---@param enabled boolean
---@return boolean
function render.EnableClipping(enabled) end

---@param normal Vector
---@param distance number
function render.PushCustomClipPlane(normal, distance) end

function render.PopCustomClipPlane() end

---@param mode number
function render.PushFilterMin(mode) end

---@param mode number
function render.PushFilterMag(mode) end

function render.PopFilterMin() end

function render.PopFilterMag() end

---@return boolean
function render.SupportsHDR() end

---@return boolean
function render.SupportsPixelShaders_2_0() end

---@return boolean
function render.SupportsPixelShaders_1_4() end

---@return boolean
function render.SupportsVertexShaders_2_0() end

---@return boolean
function render.IsDrawingSkybox() end

---@return boolean
function render.IsTakingScreenshot() end

---@return number
function render.GetDXLevel() end

---@return number
function render.MaxTextureWidth() end

---@return number
function render.MaxTextureHeight() end
