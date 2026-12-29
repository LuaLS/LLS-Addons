---@meta

render = {}

---@param startPos Vector
---@param width number
---@param textureEnd number
---@param color Color
function render.add3DBeam(startPos, width, textureEnd, color) end

---@param captureData table
---@return string
function render.captureImage(captureData) end

function render.capturePixels() end

---@param clr? Color
---@param clearDepth? boolean
---@param clearStencil? boolean
function render.clear(clr, clearDepth, clearStencil) end

---@param r number
---@param g number
---@param b number
---@param a number
---@param Clear boolean
function render.clearBuffersObeyStencil(r, g, b, a, Clear) end

---@param clearStencil? boolean
function render.clearDepth(clearStencil) end

---@param r number
---@param g number
---@param b number
---@param a number
---@param clearDepth? boolean
---@param clearStencil? boolean
function render.clearRGBA(r, g, b, a, clearDepth, clearStencil) end

function render.clearStencil() end

---@param originX number
---@param originY number
---@param endX number
---@param endY number
---@param stencilValue number
function render.clearStencilBufferRectangle(originX, originY, endX, endY, stencilValue) end

---@param pos Vector
---@param normal Vector
---@return Vector
function render.computeDynamicLighting(pos, normal) end

---@param pos Vector
---@param normal Vector
---@return Vector
function render.computeLighting(pos, normal) end

---@param font string
---@param size? number
---@param weight? number
---@param antialias? boolean
---@param additive? boolean
---@param shadow? boolean
---@param outline? boolean
---@param blursize? number
---@param extended? boolean
---@param scanlines? number
---@return string
function render.createFont(font, size, weight, antialias, additive, shadow, outline, blursize, extended, scanlines) end

---@param tx string
---@param cb? function
---@param done? function
---@return Material
function render.createMaterial(tx, cb, done) end

---@param name string
function render.createRenderTarget(name) end

---@param ply? Player
---@param screen? Entity
---@return number?, number?
function render.cursorPos(ply, screen) end

---@param min number
---@param max number
function render.depthRange(min, max) end

---@param name string
function render.destroyRenderTarget(name) end

---@param mat Material
function render.destroyTexture(mat) end

function render.disableScissorRect() end

---@param startPos Vector
---@param endPos Vector
---@param width number
---@param textureStart number
---@param textureEnd number
function render.draw3DBeam(startPos, endPos, width, textureStart, textureEnd) end

---@param origin Vector
---@param angle Angle
---@param mins Vector
---@param maxs Vector
function render.draw3DBox(origin, angle, mins, maxs) end

---@param startPos Vector
---@param endPos Vector
---@param writeZ? boolean
function render.draw3DLine(startPos, endPos, writeZ) end

---@param vert1 Vector
---@param vert2 Vector
---@param vert3 Vector
---@param vert4 Vector
function render.draw3DQuad(vert1, vert2, vert3, vert4) end

---@param pos Vector
---@param norm Vector
---@param width number
---@param height number
---@param rot? number
function render.draw3DQuadEasy(pos, norm, width, height, rot) end

---@param vert1 table
---@param vert2 table
---@param vert3 table
---@param vert4 table
function render.draw3DQuadUV(vert1, vert2, vert3, vert4) end

---@param pos Vector
---@param radius number
---@param longitudeSteps number
---@param latitudeSteps number
function render.draw3DSphere(pos, radius, longitudeSteps, latitudeSteps) end

---@param pos Vector
---@param width number
---@param height number
---@param Color? Color
function render.draw3DSprite(pos, width, height, Color) end

---@param vert1 Vector
---@param vert2 Vector
---@param vert3 Vector
function render.draw3DTriangle(vert1, vert2, vert3) end

---@param vert1 table
---@param vert2 table
---@param vert3 table
function render.draw3DTriangleUV(vert1, vert2, vert3) end

---@param origin Vector
---@param angle Angle
---@param mins Vector
---@param maxs Vector
---@param writeZ? boolean
function render.draw3DWireframeBox(origin, angle, mins, maxs, writeZ) end

---@param pos Vector
---@param radius number
---@param longitudeSteps number
---@param latitudeSteps number
---@param writeZ? boolean
function render.draw3DWireframeSphere(pos, radius, longitudeSteps, latitudeSteps, writeZ) end

---@param blurx number
---@param blury number
---@param passes number
function render.drawBlurEffect(blurx, blury, passes) end

---@param x number
---@param y number
---@param radius number
function render.drawCircle(x, y, radius) end

---@param x number
---@param y number
---@param radius number
function render.drawFilledCircle(x, y, radius) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
function render.drawLine(x1, y1, x2, y2) end

---@param w number
---@param h number
---@param dataR table
---@param dataG table
---@param dataB table
function render.drawPixelsRGB(w, h, dataR, dataG, dataB) end

---@param w number
---@param h number
---@param dataR table
---@param dataG table
---@param dataB table
---@param dataA table
function render.drawPixelsRGBA(w, h, dataR, dataG, dataB, dataA) end

---@param dstX number
---@param dstY number
---@param srcX number
---@param srcY number
---@param srcW number
---@param srcH number
---@param subrectW number
---@param subrectH number
---@param dataR table
---@param dataG table
---@param dataB table
function render.drawPixelsSubrectRGB(dstX, dstY, srcX, srcY, srcW, srcH, subrectW, subrectH, dataR, dataG, dataB) end

---@param dstX number
---@param dstY number
---@param srcX number
---@param srcY number
---@param srcW number
---@param srcH number
---@param subrectW number
---@param subrectH number
---@param dataR table
---@param dataG table
---@param dataB table
---@param dataA table
function render.drawPixelsSubrectRGBA(dstX, dstY, srcX, srcY, srcW, srcH, subrectW, subrectH, dataR, dataG, dataB, dataA) end

---@param poly table
function render.drawPoly(poly) end

---@param x number
---@param y number
---@param w number
---@param h number
function render.drawRect(x, y, w, h) end

---@param x number
---@param y number
---@param w number
---@param h number
function render.drawRectFast(x, y, w, h) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param thickness? number
function render.drawRectOutline(x, y, w, h, thickness) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param rot number
function render.drawRectRotated(x, y, w, h, rot) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param rot number
function render.drawRectRotatedFast(x, y, w, h, rot) end

---@param r number
---@param x number
---@param y number
---@param w number
---@param h number
function render.drawRoundedBox(r, x, y, w, h) end

---@param r number
---@param x number
---@param y number
---@param w number
---@param h number
---@param tl? boolean
---@param tr? boolean
---@param bl? boolean
---@param br? boolean
function render.drawRoundedBoxEx(r, x, y, w, h, tl, tr, bl, br) end

---@param x number
---@param y number
---@param text string
---@param xalign? number
---@param yalign? number
---@return number, number
function render.drawSimpleText(x, y, text, xalign, yalign) end

---@param x number
---@param y number
---@param text string
---@param outlinewidth number
---@param outlinecolor Color
---@param xalign? number
---@param yalign? number
---@return number, number
function render.drawSimpleTextOutlined(x, y, text, outlinewidth, outlinecolor, xalign, yalign) end

---@param x number
---@param y number
---@param text string
---@param alignment? number
function render.drawText(x, y, text, alignment) end

---@param x number
---@param y number
---@param w number
---@param h number
function render.drawTexturedRect(x, y, w, h) end

---@param x number
---@param y number
---@param w number
---@param h number
function render.drawTexturedRectFast(x, y, w, h) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param rot number
function render.drawTexturedRectRotated(x, y, w, h, rot) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param rot number
function render.drawTexturedRectRotatedFast(x, y, w, h, rot) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param startU number
---@param startV number
---@param endU number
---@param endV number
function render.drawTexturedRectUV(x, y, w, h, startU, startV, endU, endV) end

---@param x number
---@param y number
---@param w number
---@param h number
---@param startU number
---@param startV number
---@param endU number
---@param endV number
---@param UVHack? boolean
function render.drawTexturedRectUVFast(x, y, w, h, startU, startV, endU, endV, UVHack) end

---@param vert1 table
---@param vert2 table
---@param vert3 table
function render.drawTexturedTriangleUV(vert1, vert2, vert3) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param x3 number
---@param y3 number
function render.drawTriangle(x1, y1, x2, y2, x3, y3) end

---@param state boolean
---@return boolean
function render.enableClipping(state) end

---@param enable boolean
function render.enableDepth(enable) end

---@param startX number
---@param startY number
---@param endX number
---@param endY number
function render.enableScissorRect(startX, startY, endX, endY) end

function render.end3DBeam() end

---@return Vector
function render.getAmbientLightColor() end

---@return Angle
function render.getAngles() end

---@return number
function render.getBlend() end

---@return Color
function render.getColor() end

---@return number, number, number
function render.getColorModulation() end

---@return string
function render.getDefaultFont() end

---@return Vector
function render.getEye() end

---@return Vector
function render.getEyePos() end

---@return Vector
function render.getEyeVector() end

---@return number, number, number
function render.getFogColor() end

---@return number
function render.getFogDensity() end

---@return number, number, number
function render.getFogDistances() end

---@return number
function render.getFogMode() end

---@return number, number
function render.getGameResolution() end

---@return boolean
function render.getHDREnabled() end

---@param pos Vector
---@return Vector
function render.getLightColor(pos) end

---@return VMatrix
function render.getMatrix() end

---@return Vector
function render.getOrigin() end

---@return number, number
function render.getResolution() end

---@param textureIndex? number
---@return string
function render.getScreenEffectTexture(textureIndex) end

---@return Entity
function render.getScreenEntity() end

---@param e Entity
---@return table
function render.getScreenInfo(e) end

---@param text string
---@return number, number
function render.getTextSize(text) end

---@return Color
function render.getTint() end

---@return number, number, number, number
function render.getTintRGBA() end

---@param curview? boolean
---@return table
function render.getViewSetup(curview) end

---@return boolean
function render.isHUDActive() end

---@return boolean
function render.isInRenderTarget() end

---@return boolean
function render.isInRenderView() end

---@param on boolean
---@param srcBlend? number
---@param destBlend? number
---@param blendFunc? number
---@param srcBlendAlpha? number
---@param destBlendAlpha? number
---@param blendFuncAlpha? number
function render.overrideBlend(on, srcBlend, destBlend, blendFunc, srcBlendAlpha, destBlendAlpha, blendFuncAlpha) end

---@param str string
---@param maxsize? number
---@return Markup
function render.parseMarkup(str, maxsize) end

---@param position Vector
---@param radius number
---@return number
function render.pixelVisible(position, radius) end

function render.popCustomClipPlane() end

function render.popMatrix() end

function render.popViewMatrix() end

---@param normal Vector
---@param distance number
function render.pushCustomClipPlane(normal, distance) end

---@param transform VMatrix
---@param absolute? boolean
function render.pushMatrix(transform, absolute) end

---@param tbl table
function render.pushViewMatrix(tbl) end

---@param x number
---@param y number
---@return Color
function render.readPixel(x, y) end

---@param x number
---@param y number
---@return number, number, number, number
function render.readPixelRGBA(x, y) end

---@param name string
---@return boolean
function render.renderTargetExists(name) end

---@param tbl table
function render.renderView(tbl) end

---@return number
function render.renderViewsLeft() end

---@param r number
---@param g number
---@param b number
function render.resetModelLighting(r, g, b) end

function render.resetStencil() end

---@param amplitude number
---@param frequency number
---@param duration number
function render.screenShake(amplitude, frequency, duration) end

---@param name? string
function render.selectRenderTarget(name) end

---@param col Color
---@param screen? Entity
function render.setBackgroundColor(col, screen) end

---@param alpha number
function render.setBlend(alpha) end

---@param name? string
function render.setChipOverlay(name) end

---@param clr Color
function render.setColor(clr) end

---@param r number
---@param g number
---@param b number
function render.setColorModulation(r, g, b) end

---@param mode number
function render.setCullMode(mode) end

---@param val number
function render.setFilterMag(val) end

---@param val number
function render.setFilterMin(val) end

---@param color Color
function render.setFogColor(color) end

---@param density number
function render.setFogDensity(density) end

---@param distance number
function render.setFogEnd(distance) end

---@param height number
function render.setFogHeight(height) end

---@param mode number
function render.setFogMode(mode) end

---@param distance number
function render.setFogStart(distance) end

---@param font string
function render.setFont(font) end

---@param mode number
function render.setLightingMode(mode) end

---@param mat? Material
function render.setMaterial(mat) end

---@param mat Material
function render.setMaterialEffectAdd(mat) end

---@param mat Material
---@param levelr number
---@param levelg number
---@param levelb number
---@param colormul number
function render.setMaterialEffectBloom(mat, levelr, levelg, levelb, colormul) end

---@param mat Material
---@param cmStructure table
function render.setMaterialEffectColorModify(mat, cmStructure) end

---@param mat Material
---@param cmStructure table
function render.setMaterialEffectColourModify(mat, cmStructure) end

---@param mat Material
---@param darken number
---@param multiply number
function render.setMaterialEffectDownsample(mat, darken, multiply) end

---@param mat Material
function render.setMaterialEffectSub(mat) end

---@param mat Material
---@param patern Material
---@param scalex number
---@param scaley number
function render.setMaterialEffectTexturize(mat, patern, scalex, scaley) end

---@param lightDirection number
---@param r number
---@param g number
---@param b number
function render.setModelLighting(lightDirection, r, g, b) end

---@param r number
---@param g number
---@param b number
---@param a number
function render.setRGBA(r, g, b, a) end

---@param name? string
function render.setRenderTargetTexture(name) end

---@param screen Entity
---@param x number
---@param y number
---@param w number
---@param h number
function render.setScreenDimensions(screen, x, y, w, h) end

---@param compareFunction number
function render.setStencilCompareFunction(compareFunction) end

---@param enable boolean
function render.setStencilEnable(enable) end

---@param operation number
function render.setStencilFailOperation(operation) end

---@param operation number
function render.setStencilPassOperation(operation) end

---@param referenceValue number
function render.setStencilReferenceValue(referenceValue) end

---@param mask number
function render.setStencilTestMask(mask) end

---@param mask number
function render.setStencilWriteMask(mask) end

---@param operation number
function render.setStencilZFailOperation(operation) end

---@param ent Entity
function render.setTextureFromScreen(ent) end

---@param c Color
function render.setTint(c) end

---@param x number
---@param y number
---@param w number
---@param h number
function render.setViewPort(x, y, w, h) end

---@param enable boolean
function render.setWriteDepthToDestAlpha(enable) end

---@param segmentCount number
function render.start3DBeam(segmentCount) end

---@return boolean
function render.supportsHDR() end

---@param suppress boolean
function render.suppressEngineLighting(suppress) end

---@param startpos Vector
---@param endpos Vector
---@return Color
function render.traceSurfaceColor(startpos, endpos) end

---@param textureIndex? number
function render.updateScreenEffectTexture(textureIndex) end
