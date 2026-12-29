---@meta

---@class love.Canvas: love.Texture
local Canvas = {}

function Canvas:generateMipmaps() end

---@return number
function Canvas:getMSAA() end

---@return love.MipmapMode
function Canvas:getMipmapMode() end

---@overload fun(self: love.Canvas, slice: number|nil, mipmap: number|nil, x: number, y: number, width: number, height: number): love.ImageData
---@param slice? number
---@param mipmap? number
---@return love.ImageData
function Canvas:newImageData(slice, mipmap) end

---@overload fun(self: love.Canvas, slice: number, draw: function, ...: any)
---@param draw function
---@param ... any
function Canvas:renderTo(draw, ...) end

---@class love.Drawable: love.Object
local Drawable = {}

---@class love.Font: love.Object
local Font = {}

---@return number
function Font:getAscent() end

---@return number
function Font:getBaseline() end

---@return number
function Font:getDPIScale() end

---@return number
function Font:getDescent() end

---@return love.FilterMode,love.FilterMode,number
function Font:getFilter() end

---@return number
function Font:getHeight() end

---@overload fun(self: love.Font, left: number, right: number): number
---@param left string
---@param right string
---@return number
function Font:getKerning(left, right) end

---@return number
function Font:getLineHeight() end

---@param text string|number
---@return number
function Font:getWidth(text) end

---@param text love.ColoredText
---@param limit number
---@return number,string[]
function Font:getWrap(text, limit) end

---@param glyph string|number
---@param ... string|number
---@return boolean
function Font:hasGlyphs(glyph, ...) end

---@param ... love.Font
function Font:setFallbacks(...) end

---@param min love.FilterMode
---@param mag? love.FilterMode
---@param anisotropy? number
function Font:setFilter(min, mag, anisotropy) end

---@param height number
function Font:setLineHeight(height) end

---@class love.Image: love.Texture
local Image = {}

---@return boolean
function Image:isCompressed() end

---@return boolean
function Image:isFormatLinear() end

---@overload fun(self: love.Image, data: love.ImageData, slice: number|nil, mipmap: number|nil, x: number, y: number, reloadMipmaps?: boolean)
---@param data love.ImageData
---@param slice? number
---@param mipmap? number
function Image:replacePixels(data, slice, mipmap) end

---@class love.Mesh: love.Drawable
local Mesh = {}

---@param name string
---@param mesh love.Mesh
---@param step? love.VertexAttributeStep
---@param sourceName? string
function Mesh:attachAttribute(name, mesh, step, sourceName) end

---@param name string
---@return boolean
function Mesh:detachAttribute(name) end

function Mesh:flush() end

---@return love.MeshDrawMode
function Mesh:getDrawMode() end

---@return ...([number,number]|[nil,nil])
function Mesh:getDrawRange() end

---@return love.Texture?
function Mesh:getTexture() end

---@param index number
---@return ...number
function Mesh:getVertex(index) end

---@param vertex number
---@param attribute number
---@return ...number
function Mesh:getVertexAttribute(vertex, attribute) end

---@return number
function Mesh:getVertexCount() end

---@return love.VertexFormat
function Mesh:getVertexFormat() end

---@return number[]?
function Mesh:getVertexMap() end

---@param name string
---@return boolean
function Mesh:isAttributeEnabled(name) end

---@param name string
---@param enabled boolean
function Mesh:setAttributeEnabled(name, enabled) end

---@param mode love.MeshDrawMode
function Mesh:setDrawMode(mode) end

---@overload fun(self: love.Mesh)
---@param start number
---@param count number
function Mesh:setDrawRange(start, count) end

---@param texture? love.Texture
function Mesh:setTexture(texture) end

---@overload fun(self: love.Mesh, index: number, first: number, ...: number)
---@param index number
---@param vertex number[]
function Mesh:setVertex(index, vertex) end

---@param vertex number
---@param attribute number
---@param value number
---@param ... number
function Mesh:setVertexAttribute(vertex, attribute, value, ...) end

---@overload fun(self: love.Mesh, first: number, ...: number)
---@overload fun(self: love.Mesh, data: love.Data, indexType: love.IndexDataType, count?: number)
---@param indices? number[]
function Mesh:setVertexMap(indices) end

---@param vertices number[][]|love.Data
---@param start? number
---@param count? number
function Mesh:setVertices(vertices, start, count) end

---@class love.ParticleSystem: love.Drawable
local ParticleSystem = {}

---@return love.ParticleSystem
function ParticleSystem:clone() end

---@param count number
function ParticleSystem:emit(count) end

---@return love.AreaSpreadDistribution,number,number
function ParticleSystem:getAreaSpread() end

---@return number
function ParticleSystem:getBufferSize() end

---@return ...love.GraphicsColor
function ParticleSystem:getColors() end

---@return number
function ParticleSystem:getCount() end

---@return number
function ParticleSystem:getDirection() end

---@return love.AreaSpreadDistribution,number,number,number,boolean
function ParticleSystem:getEmissionArea() end

---@return number
function ParticleSystem:getEmissionRate() end

---@return number
function ParticleSystem:getEmitterLifetime() end

---@return love.ParticleInsertMode
function ParticleSystem:getInsertMode() end

---@return number,number,number,number
function ParticleSystem:getLinearAcceleration() end

---@return number,number
function ParticleSystem:getLinearDamping() end

---@return number,number
function ParticleSystem:getOffset() end

---@return number,number
function ParticleSystem:getParticleLifetime() end

---@return number,number
function ParticleSystem:getPosition() end

---@return love.Quad[]
function ParticleSystem:getQuads() end

---@return number,number
function ParticleSystem:getRadialAcceleration() end

---@return number,number
function ParticleSystem:getRotation() end

---@return number
function ParticleSystem:getSizeVariation() end

---@return ...number
function ParticleSystem:getSizes() end

---@return number,number
function ParticleSystem:getSpeed() end

---@return number,number
function ParticleSystem:getSpin() end

---@return number
function ParticleSystem:getSpinVariation() end

---@return number
function ParticleSystem:getSpread() end

---@return number,number
function ParticleSystem:getTangentialAcceleration() end

---@return love.Texture
function ParticleSystem:getTexture() end

---@return boolean
function ParticleSystem:hasRelativeRotation() end

---@return boolean
function ParticleSystem:isActive() end

---@return boolean
function ParticleSystem:isPaused() end

---@return boolean
function ParticleSystem:isStopped() end

---@param x number
---@param y number
function ParticleSystem:moveTo(x, y) end

function ParticleSystem:pause() end

function ParticleSystem:reset() end

---@overload fun(self: love.ParticleSystem, distribution?: 'none')
---@param distribution love.AreaSpreadDistribution
---@param dx number
---@param dy number
function ParticleSystem:setAreaSpread(distribution, dx, dy) end

---@param size number
function ParticleSystem:setBufferSize(size) end

---@overload fun(self: love.ParticleSystem, color: love.GraphicsColor, ...: love.GraphicsColor)
---@param red number
---@param green number
---@param blue number
---@param alpha number
---@param ... number
function ParticleSystem:setColors(red, green, blue, alpha, ...) end

---@param angle number
function ParticleSystem:setDirection(angle) end

---@overload fun(self: love.ParticleSystem, distribution?: 'none')
---@param distribution love.AreaSpreadDistribution
---@param dx number
---@param dy number
---@param angle? number
---@param relativeToCenter? boolean
function ParticleSystem:setEmissionArea(distribution, dx, dy, angle, relativeToCenter) end

---@param rate number
function ParticleSystem:setEmissionRate(rate) end

---@param lifetime number
function ParticleSystem:setEmitterLifetime(lifetime) end

---@param mode love.ParticleInsertMode
function ParticleSystem:setInsertMode(mode) end

---@param minX number
---@param minY number
---@param maxX? number
---@param maxY? number
function ParticleSystem:setLinearAcceleration(minX, minY, maxX, maxY) end

---@param min number
---@param max? number
function ParticleSystem:setLinearDamping(min, max) end

---@param x number
---@param y number
function ParticleSystem:setOffset(x, y) end

---@param min number
---@param max? number
function ParticleSystem:setParticleLifetime(min, max) end

---@param x number
---@param y number
function ParticleSystem:setPosition(x, y) end

---@overload fun(self: love.ParticleSystem, quads: love.Quad[])
---@param ... love.Quad
function ParticleSystem:setQuads(...) end

---@param min number
---@param max? number
function ParticleSystem:setRadialAcceleration(min, max) end

---@param enabled boolean
function ParticleSystem:setRelativeRotation(enabled) end

---@param min number
---@param max? number
function ParticleSystem:setRotation(min, max) end

---@param variation number
function ParticleSystem:setSizeVariation(variation) end

---@param size number
---@param ... number
function ParticleSystem:setSizes(size, ...) end

---@param min number
---@param max? number
function ParticleSystem:setSpeed(min, max) end

---@param min number
---@param max? number
function ParticleSystem:setSpin(min, max) end

---@param variation number
function ParticleSystem:setSpinVariation(variation) end

---@param angle number
function ParticleSystem:setSpread(angle) end

---@param min number
---@param max? number
function ParticleSystem:setTangentialAcceleration(min, max) end

---@param texture love.Texture
function ParticleSystem:setTexture(texture) end

function ParticleSystem:start() end

function ParticleSystem:stop() end

---@param dt number
function ParticleSystem:update(dt) end

---@class love.Quad: love.Object
local Quad = {}

---@return number
function Quad:getLayer() end

---@return number,number
function Quad:getTextureDimensions() end

---@return number,number,number,number
function Quad:getViewport() end

---@param layer number
function Quad:setLayer(layer) end

---@overload fun(self: love.Quad, x: number, y: number, width: number, height: number, textureWidth: number, textureHeight: number)
---@param x number
---@param y number
---@param width number
---@param height number
function Quad:setViewport(x, y, width, height) end

---@class love.Shader: love.Object
local Shader = {}

---@return string
function Shader:getWarnings() end

---@param name string
---@return boolean
function Shader:hasUniform(name) end

---@overload fun(self: love.Shader, name: string, layout: love.MatrixLayout, matrix: number[]|number[][]|love.Transform, ...: number[]|number[][]|love.Transform)
---@overload fun(self: love.Shader, name: string, data: love.Data, offset?: number, size?: number)
---@overload fun(self: love.Shader, name: string, layout: love.MatrixLayout, data: love.Data, offset?: number, size?: number)
---@overload fun(self: love.Shader, name: string, data: love.Data, layout: love.MatrixLayout, offset?: number, size?: number)
---@param name string
---@param value love.ShaderValue
---@param ... love.ShaderValue
function Shader:send(name, value, ...) end

---@overload fun(self: love.Shader, name: string, data: love.Data, offset?: number, size?: number)
---@param name string
---@param color love.GraphicsColor
---@param ... love.GraphicsColor
function Shader:sendColor(name, color, ...) end

---@class love.SpriteBatch: love.Drawable
local SpriteBatch = {}

---@overload fun(self: love.SpriteBatch, transform: love.Transform): number
---@overload fun(self: love.SpriteBatch, quad: love.Quad, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number): number
---@overload fun(self: love.SpriteBatch, quad: love.Quad, transform: love.Transform): number
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
---@return number
function SpriteBatch:add(x, y, angle, sx, sy, ox, oy, kx, ky) end

---@overload fun(self: love.SpriteBatch, layer: number, transform: love.Transform): number
---@overload fun(self: love.SpriteBatch, layer: number, quad: love.Quad, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number): number
---@overload fun(self: love.SpriteBatch, layer: number, quad: love.Quad, transform: love.Transform): number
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
---@return number
function SpriteBatch:addLayer(layer, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@param name string
---@param mesh love.Mesh
function SpriteBatch:attachAttribute(name, mesh) end

function SpriteBatch:clear() end

function SpriteBatch:flush() end

---@return number
function SpriteBatch:getBufferSize() end

---@return ...([number,number,number,number]|[nil,nil,nil,nil])
function SpriteBatch:getColor() end

---@return number
function SpriteBatch:getCount() end

---@return ...([number,number]|[nil,nil])
function SpriteBatch:getDrawRange() end

---@return love.Texture
function SpriteBatch:getTexture() end

---@overload fun(self: love.SpriteBatch, index: number, transform: love.Transform)
---@overload fun(self: love.SpriteBatch, index: number, quad: love.Quad, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number)
---@overload fun(self: love.SpriteBatch, index: number, quad: love.Quad, transform: love.Transform)
---@param index number
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
function SpriteBatch:set(index, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@overload fun(self: love.SpriteBatch, color: love.GraphicsColor)
---@overload fun(self: love.SpriteBatch)
---@param red number
---@param green number
---@param blue number
---@param alpha? number
function SpriteBatch:setColor(red, green, blue, alpha) end

---@overload fun(self: love.SpriteBatch)
---@param start number
---@param count number
function SpriteBatch:setDrawRange(start, count) end

---@overload fun(self: love.SpriteBatch, index: number, layer: number, transform: love.Transform)
---@overload fun(self: love.SpriteBatch, index: number, layer: number, quad: love.Quad, x?: number, y?: number, angle?: number, sx?: number, sy?: number, ox?: number, oy?: number, kx?: number, ky?: number)
---@overload fun(self: love.SpriteBatch, index: number, layer: number, quad: love.Quad, transform: love.Transform)
---@param index number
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
function SpriteBatch:setLayer(index, layer, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@param texture love.Texture
function SpriteBatch:setTexture(texture) end

---@class love.Text: love.Drawable
local Text = {}

---@overload fun(self: love.Text, text: love.ColoredText, transform: love.Transform): number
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
---@return number
function Text:add(text, x, y, angle, sx, sy, ox, oy, kx, ky) end

---@overload fun(self: love.Text, text: love.ColoredText, limit: number, align: love.AlignMode, transform: love.Transform): number
---@param text love.ColoredText
---@param limit number
---@param align love.AlignMode
---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
---@return number
function Text:addf(text, limit, align, x, y, angle, sx, sy, ox, oy, kx, ky) end

function Text:clear() end

---@param index? number
---@return number,number
function Text:getDimensions(index) end

---@return love.Font
function Text:getFont() end

---@param index? number
---@return number
function Text:getHeight(index) end

---@param index? number
---@return number
function Text:getWidth(index) end

---@param text love.ColoredText
function Text:set(text) end

---@param font love.Font
function Text:setFont(font) end

---@param text love.ColoredText
---@param limit number
---@param align love.AlignMode
function Text:setf(text, limit, align) end

---@class love.Texture: love.Drawable
local Texture = {}

---@return number
function Texture:getDPIScale() end

---@param mipmap? number
---@return number
function Texture:getDepth(mipmap) end

---@return love.CompareMode?
function Texture:getDepthSampleMode() end

---@param mipmap? number
---@return number,number
function Texture:getDimensions(mipmap) end

---@return love.FilterMode,love.FilterMode,number
function Texture:getFilter() end

---@return love.PixelFormat
function Texture:getFormat() end

---@param mipmap? number
---@return number
function Texture:getHeight(mipmap) end

---@return number
function Texture:getLayerCount() end

---@return number
function Texture:getMipmapCount() end

---@return love.FilterMode?,number
function Texture:getMipmapFilter() end

---@param mipmap? number
---@return number,number
function Texture:getPixelDimensions(mipmap) end

---@param mipmap? number
---@return number
function Texture:getPixelHeight(mipmap) end

---@param mipmap? number
---@return number
function Texture:getPixelWidth(mipmap) end

---@return love.TextureType
function Texture:getTextureType() end

---@param mipmap? number
---@return number
function Texture:getWidth(mipmap) end

---@return love.WrapMode,love.WrapMode,love.WrapMode
function Texture:getWrap() end

---@return boolean
function Texture:isReadable() end

---@param compare? love.CompareMode
function Texture:setDepthSampleMode(compare) end

---@param min love.FilterMode
---@param mag? love.FilterMode
---@param anisotropy? number
function Texture:setFilter(min, mag, anisotropy) end

---@param filter? love.FilterMode
---@param sharpness? number
function Texture:setMipmapFilter(filter, sharpness) end

---@param horizontal love.WrapMode
---@param vertical? love.WrapMode
---@param depth? love.WrapMode
---@return boolean
function Texture:setWrap(horizontal, vertical, depth) end

---@class love.Video: love.Drawable
local Video = {}

---@return number,number
function Video:getDimensions() end

---@return love.FilterMode,love.FilterMode,number
function Video:getFilter() end

---@return number
function Video:getHeight() end

---@return number,number
function Video:getPixelDimensions() end

---@return number
function Video:getPixelHeight() end

---@return number
function Video:getPixelWidth() end

---@return love.Source?
function Video:getSource() end

---@return love.VideoStream
function Video:getStream() end

---@return number
function Video:getWidth() end

---@return boolean
function Video:isPlaying() end

function Video:pause() end

function Video:play() end

function Video:rewind() end

---@param offset number
function Video:seek(offset) end

---@param min love.FilterMode
---@param mag? love.FilterMode
---@param anisotropy? number
function Video:setFilter(min, mag, anisotropy) end

---@param source? love.Source
function Video:setSource(source) end

---@return number
function Video:tell() end
