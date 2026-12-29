---@meta

love.graphics = {}

---@param transform love.Transform
function love.graphics.applyTransform(transform) end

---@overload fun(mode: love.DrawMode, arcType: love.ArcType, x: number, y: number, radius: number, angle1: number, angle2: number, segments?: number)
---@param mode love.DrawMode
---@param x number
---@param y number
---@param radius number
---@param angle1 number
---@param angle2 number
---@param segments? number
function love.graphics.arc(mode, x, y, radius, angle1, angle2, segments) end

---@param destination string|love.Channel|fun(image:love.ImageData)
function love.graphics.captureScreenshot(destination) end

---@param mode love.DrawMode
---@param x number
---@param y number
---@param radius number
---@param segments? number
function love.graphics.circle(mode, x, y, radius, segments) end

---@overload fun(color?: boolean, stencil?: boolean|number, depth?: boolean|number)
---@overload fun(color: love.GraphicsColor, ...: love.GraphicsColor|boolean|number|nil)
---@param red number
---@param green number
---@param blue number
---@param alpha? number
---@param stencil? boolean|number
---@param depth? boolean|number
function love.graphics.clear(red, green, blue, alpha, stencil, depth) end

---@param colors? boolean|boolean[]
---@param depthStencil? boolean
function love.graphics.discard(colors, depthStencil) end

---@overload fun(drawable: love.Drawable, transform: love.Transform)
---@overload fun(texture: love.Texture, quad: love.Quad, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number)
---@overload fun(texture: love.Texture, quad: love.Quad, transform: love.Transform)
---@param drawable love.Drawable
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
function love.graphics.draw(drawable, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@overload fun(mesh: love.Mesh, instanceCount: number, transform: love.Transform)
---@param mesh love.Mesh
---@param instanceCount number
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
function love.graphics.drawInstanced(mesh, instanceCount, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@overload fun(texture: love.Texture, layer: number, transform: love.Transform)
---@overload fun(texture: love.Texture, layer: number, quad: love.Quad, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number)
---@overload fun(texture: love.Texture, layer: number, quad: love.Quad, transform: love.Transform)
---@param texture love.Texture
---@param layer number
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
function love.graphics.drawLayer(texture, layer, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@param mode love.DrawMode
---@param x number
---@param y number
---@param radiusX number
---@param radiusY number
---@param segments? number
function love.graphics.ellipse(mode, x, y, radiusX, radiusY, segments) end

function love.graphics.flushBatch() end

---@return number,number,number,number
function love.graphics.getBackgroundColor() end

---@return love.BlendMode,love.BlendAlphaMode
function love.graphics.getBlendMode() end

---@return love.Canvas?
function love.graphics.getCanvas() end

---@overload fun(readable: boolean, formats?: table): love.PixelFormatSupport
---@param formats? table
---@return love.PixelFormatSupport
function love.graphics.getCanvasFormats(formats) end

---@return number,number,number,number
function love.graphics.getColor() end

---@return boolean,boolean,boolean,boolean
function love.graphics.getColorMask() end

---@return number
function love.graphics.getDPIScale() end

---@return love.FilterMode,love.FilterMode,number
function love.graphics.getDefaultFilter() end

---@return love.FilterMode?,number
function love.graphics.getDefaultMipmapFilter() end

---@return love.CompareMode,boolean
function love.graphics.getDepthMode() end

---@return number,number
function love.graphics.getDimensions() end

---@return love.Font
function love.graphics.getFont() end

---@return love.VertexWinding
function love.graphics.getFrontFaceWinding() end

---@return number
function love.graphics.getHeight() end

---@param formats? table
---@return love.PixelFormatSupport
function love.graphics.getImageFormats(formats) end

---@return love.LineJoin
function love.graphics.getLineJoin() end

---@return love.LineStyle
function love.graphics.getLineStyle() end

---@return number
function love.graphics.getLineWidth() end

---@return love.CullMode
function love.graphics.getMeshCullMode() end

---@return number,number
function love.graphics.getPixelDimensions() end

---@return number
function love.graphics.getPixelHeight() end

---@return number
function love.graphics.getPixelWidth() end

---@return number
function love.graphics.getPointSize() end

---@return string,string,string,string
function love.graphics.getRendererInfo() end

---@return ...([number,number,number,number]|[nil,nil,nil,nil])
function love.graphics.getScissor() end

---@return love.Shader?
function love.graphics.getShader() end

---@return number
function love.graphics.getStackDepth() end

---@param stats? table
---@return love.GraphicsStats
function love.graphics.getStats(stats) end

---@return love.CompareMode,number
function love.graphics.getStencilTest() end

---@param features? table
---@return love.GraphicsSupport
function love.graphics.getSupported(features) end

---@param limits? table
---@return love.GraphicsLimits
function love.graphics.getSystemLimits(limits) end

---@param types? table
---@return love.TextureTypeSupport
function love.graphics.getTextureTypes(types) end

---@return number
function love.graphics.getWidth() end

---@param x number
---@param y number
---@param width number
---@param height number
function love.graphics.intersectScissor(x, y, width, height) end

---@param x number
---@param y number
---@return number,number
function love.graphics.inverseTransformPoint(x, y) end

---@return boolean
function love.graphics.isActive() end

---@return boolean
function love.graphics.isCreated() end

---@return boolean
function love.graphics.isGammaCorrect() end

---@return boolean
function love.graphics.isWireframe() end

---@overload fun(vertices: number[])
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param ... number
function love.graphics.line(x1, y1, x2, y2, ...) end

---@param slices love.ImageSource|love.ImageSource[]|love.ImageSource[][]
---@param settings? love.ImageSettings
---@return love.Image
function love.graphics.newArrayImage(slices, settings) end

---@overload fun(width: number, height: number, layers: number, settings?: love.CanvasSettings): love.Canvas
---@param width? number
---@param height? number
---@param settings? love.CanvasSettings
---@return love.Canvas
function love.graphics.newCanvas(width, height, settings) end

---@param faces love.ImageSource|love.ImageSource[]|love.ImageSource[][]
---@param settings? love.ImageSettings
---@return love.Image
function love.graphics.newCubeImage(faces, settings) end

---@overload fun(source: string|love.File|love.Data, size?: number, hinting?: love.HintingMode, dpiScale?: number): love.Font
---@overload fun(source: string|love.File|love.FileData, images: love.FontImageSource|love.FontImageSource[], dpiScale?: number): love.Font
---@overload fun(rasterizer: love.Rasterizer): love.Font
---@param size? number
---@param hinting? love.HintingMode
---@param dpiScale? number
---@return love.Font
function love.graphics.newFont(size, hinting, dpiScale) end

---@param source love.ImageSource|love.ImageSource[]
---@param settings? love.ImageSettings
---@return love.Image
function love.graphics.newImage(source, settings) end

---@overload fun(rasterizer: love.Rasterizer): love.Font
---@param source love.FontImageSource
---@param glyphs string
---@param extraSpacing? number
---@param dpiScale? number
---@return love.Font
function love.graphics.newImageFont(source, glyphs, extraSpacing, dpiScale) end

---@overload fun(format: love.VertexFormat, vertices: number[][]|number|love.Data, mode?: love.MeshDrawMode, usage?: love.SpriteBatchUsage): love.Mesh
---@param vertices number[][]|number
---@param mode? love.MeshDrawMode
---@param usage? love.SpriteBatchUsage
---@return love.Mesh
function love.graphics.newMesh(vertices, mode, usage) end

---@param texture love.Texture
---@param bufferSize? number
---@return love.ParticleSystem
function love.graphics.newParticleSystem(texture, bufferSize) end

---@overload fun(x: number, y: number, width: number, height: number, texture: love.Texture): love.Quad
---@overload fun(x: number, y: number, width: number, height: number, layer: number, textureWidth: number, textureHeight: number): love.Quad
---@overload fun(x: number, y: number, width: number, height: number, layer: number, texture: love.Texture): love.Quad
---@param x number
---@param y number
---@param width number
---@param height number
---@param textureWidth number
---@param textureHeight number
---@return love.Quad
function love.graphics.newQuad(x, y, width, height, textureWidth, textureHeight) end

---@param source love.ShaderSource
---@param secondSource? love.ShaderSource
---@return love.Shader
function love.graphics.newShader(source, secondSource) end

---@param texture love.Texture
---@param bufferSize? number
---@param usage? love.SpriteBatchUsage
---@return love.SpriteBatch
function love.graphics.newSpriteBatch(texture, bufferSize, usage) end

---@param font love.Font
---@param text? love.ColoredText
---@return love.Text
function love.graphics.newText(font, text) end

---@param file string|love.File|love.VideoStream
---@param settings? love.VideoSettings
---@return love.Video
function love.graphics.newVideo(file, settings) end

---@param slices love.ImageSource|love.ImageSource[]|love.ImageSource[][]
---@param settings? love.ImageSettings
---@return love.Image
function love.graphics.newVolumeImage(slices, settings) end

function love.graphics.origin() end

---@overload fun(vertices: number[]|number[][])
---@param x number
---@param y number
---@param ... number
function love.graphics.points(x, y, ...) end

---@overload fun(mode: love.DrawMode, vertices: number[])
---@param mode love.DrawMode
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param x3 number
---@param y3 number
---@param ... number
function love.graphics.polygon(mode, x1, y1, x2, y2, x3, y3, ...) end

function love.graphics.pop() end

function love.graphics.present() end

---@overload fun(text: love.ColoredText, transform: love.Transform)
---@overload fun(text: love.ColoredText, font: love.Font, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number)
---@overload fun(text: love.ColoredText, font: love.Font, transform: love.Transform)
---@param text love.ColoredText
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
function love.graphics.print(text, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@overload fun(text: love.ColoredText, transform: love.Transform, limit: number, align?: love.AlignMode)
---@overload fun(text: love.ColoredText, font: love.Font, x: number, y: number, limit: number, align?: love.AlignMode, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number)
---@overload fun(text: love.ColoredText, font: love.Font, transform: love.Transform, limit: number, align?: love.AlignMode)
---@param text love.ColoredText
---@param x number
---@param y number
---@param limit number
---@param align? love.AlignMode
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
function love.graphics.printf(text, x, y, limit, align, angle, sx, sy, ox, oy, kx, ky) end

---@param stack? love.StackType
function love.graphics.push(stack) end

---@param mode love.DrawMode
---@param x number
---@param y number
---@param width number
---@param height number
---@param radiusX? number
---@param radiusY? number
---@param segments? number
function love.graphics.rectangle(mode, x, y, width, height, radiusX, radiusY, segments) end

---@param transform love.Transform
function love.graphics.replaceTransform(transform) end

function love.graphics.reset() end

---@param angle number
function love.graphics.rotate(angle) end

---@param sx? number
---@param sy? number
function love.graphics.scale(sx, sy) end

---@overload fun(color: love.GraphicsColor)
---@param red number
---@param green number
---@param blue number
---@param alpha? number
function love.graphics.setBackgroundColor(red, green, blue, alpha) end

---@param mode love.BlendMode
---@param alphaMode? love.BlendAlphaMode
function love.graphics.setBlendMode(mode, alphaMode) end

---@overload fun(canvas: love.Canvas, slice: number, mipmap?: number)
---@overload fun(targets: love.CanvasTargets)
---@param canvas? love.Canvas
---@param ... love.Canvas
function love.graphics.setCanvas(canvas, ...) end

---@overload fun(color: love.GraphicsColor)
---@param red number
---@param green number
---@param blue number
---@param alpha? number
function love.graphics.setColor(red, green, blue, alpha) end

---@overload fun()
---@param red boolean
---@param green boolean
---@param blue boolean
---@param alpha boolean
function love.graphics.setColorMask(red, green, blue, alpha) end

---@param min love.FilterMode
---@param mag? love.FilterMode
---@param anisotropy? number
function love.graphics.setDefaultFilter(min, mag, anisotropy) end

---@param filter? love.FilterMode
---@param sharpness? number
function love.graphics.setDefaultMipmapFilter(filter, sharpness) end

---@overload fun()
---@param compare love.CompareMode
---@param write boolean
function love.graphics.setDepthMode(compare, write) end

---@param font love.Font
function love.graphics.setFont(font) end

---@param winding love.VertexWinding
function love.graphics.setFrontFaceWinding(winding) end

---@param join love.LineJoin
function love.graphics.setLineJoin(join) end

---@param style love.LineStyle
function love.graphics.setLineStyle(style) end

---@param width number
function love.graphics.setLineWidth(width) end

---@param mode love.CullMode
function love.graphics.setMeshCullMode(mode) end

---@overload fun(source: string|love.File|love.Data, size?: number, hinting?: love.HintingMode, dpiScale?: number): love.Font
---@overload fun(source: string|love.File|love.FileData, images: love.FontImageSource|love.FontImageSource[], dpiScale?: number): love.Font
---@overload fun(rasterizer: love.Rasterizer): love.Font
---@param size? number
---@param hinting? love.HintingMode
---@param dpiScale? number
---@return love.Font
function love.graphics.setNewFont(size, hinting, dpiScale) end

---@param size number
function love.graphics.setPointSize(size) end

---@overload fun()
---@param x number
---@param y number
---@param width number
---@param height number
function love.graphics.setScissor(x, y, width, height) end

---@param shader? love.Shader
function love.graphics.setShader(shader) end

---@overload fun()
---@param compare love.CompareMode
---@param value number
function love.graphics.setStencilTest(compare, value) end

---@param enabled boolean
function love.graphics.setWireframe(enabled) end

---@param kx number
---@param ky number
function love.graphics.shear(kx, ky) end

---@param draw fun()
---@param action? love.StencilAction
---@param value? number
---@param keepValues? boolean|number
function love.graphics.stencil(draw, action, value, keepValues) end

---@param x number
---@param y number
---@return number,number
function love.graphics.transformPoint(x, y) end

---@param x number
---@param y number
function love.graphics.translate(x, y) end

---@param gles boolean
---@param source love.ShaderSource
---@param secondSource? love.ShaderSource
---@return ...([true]|[false,string])
function love.graphics.validateShader(gles, source, secondSource) end

return love.graphics
