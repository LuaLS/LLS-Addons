---@meta

lovr.graphics = {}

---@overload fun(compute: string|Blob): Blob
---@param vertex string|Blob
---@param fragment string|Blob
---@return Blob, Blob
function lovr.graphics.compileShader(vertex, fragment) end

---@return number, number, number, number
function lovr.graphics.getBackgroundColor() end

---@return Font
function lovr.graphics.getDefaultFont() end

---@return Lovr.Graphics.GetDevice.Device
function lovr.graphics.getDevice() end

---@return Lovr.Graphics.GetFeatures.Features
function lovr.graphics.getFeatures() end

---@return Lovr.Graphics.GetLimits.Limits
function lovr.graphics.getLimits() end

---@return Lovr.Graphics.GetStats.Stats
function lovr.graphics.getStats() end

---@return Pass|nil
function lovr.graphics.getWindowPass() end

function lovr.graphics.initialize() end

---@param format TextureFormat
---@param ... TextureFeature
---@return boolean, boolean
function lovr.graphics.isFormatSupported(format, ...) end

---@return boolean
function lovr.graphics.isHDR() end

---@return boolean
function lovr.graphics.isInitialized() end

---@return boolean
function lovr.graphics.isTimingEnabled() end

---@overload fun(blob: Blob): Buffer
---@overload fun(format: Lovr.Graphics.NewBuffer.Format|DataType, length?: number): Buffer
---@overload fun(format: Lovr.Graphics.NewBuffer.Format|DataType, data: table|Blob): Buffer
---@param size number
---@return Buffer
function lovr.graphics.newBuffer(size) end

---@overload fun(size?: number, spread?: number): Font
---@overload fun(rasterizer: Rasterizer, spread?: number): Font
---@param file string|Blob
---@param size? number
---@param spread? number
---@return Font
function lovr.graphics.newFont(file, size, spread) end

---@param properties Lovr.Graphics.NewMaterial.Properties
---@return Material
function lovr.graphics.newMaterial(properties) end

---@overload fun(vertices: table, options: Lovr.Graphics.NewMesh.Options): Mesh
---@overload fun(blob: Blob, options: Lovr.Graphics.NewMesh.Options): Mesh
---@overload fun(format: table, count: number, options: Lovr.Graphics.NewMesh.Options): Mesh
---@overload fun(format: table, vertices: table, options: Lovr.Graphics.NewMesh.Options): Mesh
---@overload fun(format: table, blob: Blob, options: Lovr.Graphics.NewMesh.Options): Mesh
---@overload fun(buffer: Buffer): Mesh
---@param count number
---@param options Lovr.Graphics.NewMesh.Options
---@return Mesh
function lovr.graphics.newMesh(count, options) end

---@overload fun(modelData: ModelData, options?: Lovr.Graphics.NewModel.Options): Model
---@param file string|Blob
---@param options? Lovr.Graphics.NewModel.Options
---@return Model
function lovr.graphics.newModel(file, options) end

---@overload fun(canvas: Lovr.Graphics.NewPass.Canvas): Pass
---@overload fun(): Pass
---@param ... Texture
---@return Pass
function lovr.graphics.newPass(...) end

---@param capacity number
---@param options Lovr.Graphics.NewRaytracer.Options
---@return Raytracer
function lovr.graphics.newRaytracer(capacity, options) end

---@param parameters Lovr.Graphics.NewSampler.Parameters
---@return Sampler
function lovr.graphics.newSampler(parameters) end

---@overload fun(compute: string|Blob, options?: Lovr.Graphics.NewShader.Options): Shader
---@overload fun(defaultshader: DefaultShader, options?: Lovr.Graphics.NewShader.Options): Shader
---@param vertex string|DefaultShader|Blob
---@param fragment string|DefaultShader|Blob
---@param options? Lovr.Graphics.NewShader.Options
---@return Shader
function lovr.graphics.newShader(vertex, fragment, options) end

---@overload fun(width: number, height: number, options?: Lovr.Graphics.NewTexture.Options): Texture
---@overload fun(width: number, height: number, layers: number, options?: Lovr.Graphics.NewTexture.Options): Texture
---@overload fun(image: Image, options?: Lovr.Graphics.NewTexture.Options): Texture
---@overload fun(images: (string|Blob|Image)[], options?: Lovr.Graphics.NewTexture.Options): Texture
---@param file string|Blob
---@param options? Lovr.Graphics.NewTexture.Options
---@return Texture
function lovr.graphics.newTexture(file, options) end

---@param parent Texture
---@param options? Lovr.Graphics.NewTextureView.Options
---@return Texture
function lovr.graphics.newTextureView(parent, options) end

function lovr.graphics.present() end

---@overload fun(hex: number, a?: number)
---@overload fun(table: number[])
---@param r number
---@param g number
---@param b number
---@param a? number
function lovr.graphics.setBackgroundColor(r, g, b, a) end

---@param enable boolean
function lovr.graphics.setTimingEnabled(enable) end

---@overload fun(t: (Pass|boolean)[]): boolean
---@param ... Pass|boolean|nil
---@return boolean
function lovr.graphics.submit(...) end

function lovr.graphics.wait() end
