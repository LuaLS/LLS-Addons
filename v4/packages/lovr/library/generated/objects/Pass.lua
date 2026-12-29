---@meta

---@class Pass: Object
local Methods = {}

function Methods:barrier() end

---@return number
function Methods:beginTally() end

---@overload fun(position: vector, size: vector, orientation: quaternion, style?: DrawStyle)
---@overload fun(transform: Mat4, style?: DrawStyle)
---@param x? number
---@param y? number
---@param z? number
---@param width? number
---@param height? number
---@param depth? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param style? DrawStyle
function Methods:box(x, y, z, width, height, depth, angle, ax, ay, az, style) end

---@overload fun(position: vector, radius?: number, length?: number, orientation: quaternion, segments?: number)
---@overload fun(transform: Mat4, segments?: number)
---@overload fun(p1: vector, p2: vector, radius?: number, segments?: number)
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param length? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param segments? number
function Methods:capsule(x, y, z, radius, length, angle, ax, ay, az, segments) end

---@overload fun(position: vector, radius?: number, orientation: quaternion, style?: DrawStyle, angle1?: number, angle2?: number, segments?: number)
---@overload fun(transform: Mat4, style?: DrawStyle, angle1?: number, angle2?: number, segments?: number)
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param style? DrawStyle
---@param angle1? number
---@param angle2? number
---@param segments? number
function Methods:circle(x, y, z, radius, angle, ax, ay, az, style, angle1, angle2, segments) end

---@overload fun(buffer: Buffer, offset?: number)
---@param x? number
---@param y? number
---@param z? number
function Methods:compute(x, y, z) end

---@overload fun(position: vector, radius?: number, length?: number, orientation: quaternion, segments?: number)
---@overload fun(transform: Mat4, segments?: number)
---@overload fun(p1: vector, p2: vector, radius?: number, segments?: number)
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param length? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param segments? number
function Methods:cone(x, y, z, radius, length, angle, ax, ay, az, segments) end

---@overload fun(position: vector, size?: number, orientation: quaternion, style?: DrawStyle)
---@overload fun(transform: Mat4, style?: DrawStyle)
---@param x? number
---@param y? number
---@param z? number
---@param size? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param style? DrawStyle
function Methods:cube(x, y, z, size, angle, ax, ay, az, style) end

---@overload fun(position: vector, radius?: number, length?: number, orientation: quaternion, capped?: boolean, angle1?: number, angle2?: number, segments?: number)
---@overload fun(transform: Mat4, capped?: boolean, angle1?: number, angle2?: number, segments?: number)
---@overload fun(p1: vector, p2: vector, radius?: number, capped?: boolean, angle1?: number, angle2?: number, segments?: number)
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param length? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param capped? boolean
---@param angle1? number
---@param angle2? number
---@param segments? number
function Methods:cylinder(x, y, z, radius, length, angle, ax, ay, az, capped, angle1, angle2, segments) end

---@overload fun(object: Model|Mesh|Texture, position: vector, scale3: vector, orientation: quaternion, instances?: number)
---@overload fun(object: Model|Mesh|Texture, transform: Mat4, instances?: number)
---@param object Model|Mesh|Texture
---@param x? number
---@param y? number
---@param z? number
---@param scale? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param instances? number
function Methods:draw(object, x, y, z, scale, angle, ax, ay, az, instances) end

---@overload fun(model: Model, mesh: number, position: vector, scale3: vector, orientation: quaternion, instances?: number)
---@overload fun(model: Model, mesh: number, transform: Mat4, instances?: number)
---@overload fun(model: Model, mesh: number, part: number, x?: number, y?: number, z?: number, scale?: number, angle?: number, ax?: number, ay?: number, az?: number, instances?: number)
---@overload fun(model: Model, mesh: number, part: number, position: vector, scale3: vector, orientation: quaternion, instances?: number)
---@overload fun(model: Model, mesh: number, part: number, transform: Mat4, instances?: number)
---@param model Model
---@param mesh number
---@param x? number
---@param y? number
---@param z? number
---@param scale? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param instances? number
function Methods:drawPart(model, mesh, x, y, z, scale, angle, ax, ay, az, instances) end

---@overload fun()
---@param texture Texture
function Methods:fill(texture) end

---@return number
function Methods:finishTally() end

---@overload fun()
---@return Lovr.Graphics.Pass.GetCanvas.Canvas
function Methods:getCanvas() end

---@return table
function Methods:getClear() end

---@return number, number
function Methods:getDimensions() end

---@return number
function Methods:getHeight() end

---@return string
function Methods:getLabel() end

---@overload fun(view: number, matrix: Mat4): Mat4
---@param view number
---@return number, number, number, number
function Methods:getProjection(view) end

---@return Lovr.Graphics.Pass.GetStats.Stats
function Methods:getStats() end

---@return Buffer, number
function Methods:getTallyBuffer() end

---@return number
function Methods:getViewCount() end

---@overload fun(view: number, matrix: Mat4, invert?: boolean): Mat4
---@param view number
---@return number, number, number, number, number, number, number
function Methods:getViewPose(view) end

---@param x number
---@param y number
---@param view? number
---@return number, number, number, number, number, number
function Methods:getViewRay(x, y, view) end

---@return number
function Methods:getWidth() end

---@overload fun(t: (number|vector)[])
---@overload fun(v1: vector, v2: vector, ...: vector)
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param ... number
function Methods:line(x1, y1, z1, x2, y2, z2, ...) end

---@overload fun(vertices?: Buffer, position: vector, scales: vector, orientation: quaternion, start?: number, count?: number, instances?: number)
---@overload fun(vertices?: Buffer, transform: Mat4, start?: number, count?: number, instances?: number)
---@overload fun(vertices?: Buffer, indices: Buffer, x?: number, y?: number, z?: number, scale?: number, angle?: number, ax?: number, ay?: number, az?: number, start?: number, count?: number, instances?: number, base?: number)
---@overload fun(vertices?: Buffer, indices: Buffer, position: vector, scales: vector, orientation: quaternion, start?: number, count?: number, instances?: number, base?: number)
---@overload fun(vertices?: Buffer, indices: Buffer, transform: Mat4, start?: number, count?: number, instances?: number, base?: number)
---@overload fun(vertices?: Buffer, indices: Buffer, draws: Buffer, drawcount?: number, offset?: number, stride?: number)
---@param vertices? Buffer
---@param x? number
---@param y? number
---@param z? number
---@param scale? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param start? number
---@param count? number
---@param instances? number
function Methods:mesh(vertices, x, y, z, scale, angle, ax, ay, az, start, count, instances) end

---@param transform Mat4
function Methods:monkey(transform) end

function Methods:origin() end

---@overload fun(position: vector, size: vector, orientation: quaternion, style?: DrawStyle, columns?: number, rows?: number)
---@overload fun(transform: Mat4, style?: DrawStyle, columns?: number, rows?: number)
---@param x? number
---@param y? number
---@param z? number
---@param width? number
---@param height? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param style? DrawStyle
---@param columns? number
---@param rows? number
function Methods:plane(x, y, z, width, height, angle, ax, ay, az, style, columns, rows) end

---@overload fun(t: (number|vector)[])
---@overload fun(v: vector, ...: any)
---@param x number
---@param y number
---@param z number
---@param ... any
function Methods:points(x, y, z, ...) end

---@overload fun(t: (number|vector)[])
---@overload fun(v1: vector, v2: vector, ...: any)
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param ... any
function Methods:polygon(x1, y1, z1, x2, y2, z2, ...) end

---@param stack? StackType
function Methods:pop(stack) end

---@param stack? StackType
function Methods:push(stack) end

function Methods:reset() end

---@overload fun(rotation: quaternion)
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:rotate(angle, ax, ay, az) end

---@overload fun(position: vector, size: vector, orientation: quaternion, radius?: number, segments?: number)
---@overload fun(transform: Mat4, radius?: number, segments?: number)
---@param x? number
---@param y? number
---@param z? number
---@param width? number
---@param height? number
---@param thickness? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param radius? number
---@param segments? number
function Methods:roundrect(x, y, z, width, height, thickness, angle, ax, ay, az, radius, segments) end

---@overload fun(scale: vector)
---@param sx number
---@param sy? number
---@param sz? number
function Methods:scale(sx, sy, sz) end

---@overload fun(name: string, texture: Texture)
---@overload fun(name: string, sampler: Sampler)
---@overload fun(name: string, data: any)
---@param name string
---@param buffer Buffer
---@param offset? number
---@param extent? number
function Methods:send(name, buffer, offset, extent) end

---@param enable boolean
function Methods:setAlphaToCoverage(enable) end

---@overload fun()
---@overload fun(index: number, blend: BlendMode, alphaBlend: BlendAlphaMode)
---@overload fun(index: number)
---@param blend BlendMode
---@param alphaBlend BlendAlphaMode
function Methods:setBlendMode(blend, alphaBlend) end

---@overload fun(opColor: BlendOp, opAlpha: BlendOp, srcColor: BlendFactor, srcAlpha: BlendFactor, dstColor: BlendFactor, dstAlpha: BlendFactor)
---@overload fun()
---@overload fun(index: number, op: BlendOp, src: BlendFactor, dst: BlendFactor)
---@overload fun(index: number, opColor: BlendOp, opAlpha: BlendOp, srcColor: BlendFactor, srcAlpha: BlendFactor, dstColor: BlendFactor, dstAlpha: BlendFactor)
---@overload fun(index: number)
---@param op BlendOp
---@param src BlendFactor
---@param dst BlendFactor
function Methods:setBlendState(op, src, dst) end

---@overload fun(canvas: Lovr.Graphics.Pass.SetCanvas.Canvas)
---@overload fun()
---@param ... Texture
function Methods:setCanvas(...) end

---@overload fun(r: number, g: number, b: number, a?: number)
---@overload fun(clear: boolean)
---@overload fun(t: table)
---@param hex number
function Methods:setClear(hex) end

---@overload fun(t: number[])
---@overload fun(hex: number, a?: number)
---@param r number
---@param g number
---@param b number
---@param a? number
function Methods:setColor(r, g, b, a) end

---@overload fun(r: boolean, g: boolean, b: boolean, a: boolean)
---@overload fun(index: number, enable: boolean)
---@overload fun(index: number, r: boolean, g: boolean, b: boolean, a: boolean)
---@param enable boolean
function Methods:setColorWrite(enable) end

---@deprecated
---@overload fun()
---@param mode CullMode
function Methods:setCullMode(mode) end

---@param enable boolean
function Methods:setDepthClamp(enable) end

---@param offset? number
---@param sloped? number
function Methods:setDepthOffset(offset, sloped) end

---@overload fun()
---@param test CompareMode
function Methods:setDepthTest(test) end

---@param write boolean
function Methods:setDepthWrite(write) end

---@overload fun()
---@param mode CullMode
function Methods:setFaceCull(mode) end

---@param font Font
function Methods:setFont(font) end

---@overload fun()
---@param material Texture|Material
function Methods:setMaterial(material) end

---@param mode DrawMode
function Methods:setMeshMode(mode) end

---@overload fun(matrix: Mat4)
---@overload fun(view: number, type: ProjectionType, ...: number)
---@overload fun(view: number, matrix: Mat4)
---@overload fun(view: number, left: number, right: number, up: number, down: number, near?: number, far?: number)
---@param type ProjectionType
---@param ... number
function Methods:setProjection(type, ...) end

---@param sampler? Sampler|FilterMode
function Methods:setSampler(sampler) end

---@overload fun()
---@param x number
---@param y number
---@param w number
---@param h number
function Methods:setScissor(x, y, w, h) end

---@overload fun()
---@param shader Shader|DefaultShader
function Methods:setShader(shader) end

---@overload fun()
---@param test CompareMode
---@param value number
---@param mask? number
function Methods:setStencilTest(test, value, mask) end

---@overload fun()
---@param action StencilAction|StencilAction[]
---@param value? number
---@param mask? number
function Methods:setStencilWrite(action, value, mask) end

---@overload fun()
---@param buffer Buffer
---@param offset number
function Methods:setTallyBuffer(buffer, offset) end

---@param enable boolean
function Methods:setViewCull(enable) end

---@overload fun(view: number, position: vector, orientation: quaternion)
---@overload fun(view: number, matrix: Mat4, inverted: boolean)
---@param view number
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setViewPose(view, x, y, z, angle, ax, ay, az) end

---@overload fun()
---@param x number
---@param y number
---@param w number
---@param h number
---@param dmin? number
---@param dmax? number
function Methods:setViewport(x, y, w, h, dmin, dmax) end

---@param winding Winding
function Methods:setWinding(winding) end

---@param enable boolean
function Methods:setWireframe(enable) end

---@overload fun()
---@param skybox Texture
function Methods:skybox(skybox) end

---@overload fun(position: vector, radius?: number, orientation: quaternion, longitudes?: number, latitudes?: number)
---@overload fun(transform: Mat4, longitudes?: number, latitudes?: number)
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param longitudes? number
---@param latitudes? number
function Methods:sphere(x, y, z, radius, angle, ax, ay, az, longitudes, latitudes) end

---@overload fun(text: string, position: vector, scale?: number, orientation: quaternion, wrap?: number, halign?: HorizontalAlign, valign?: VerticalAlign)
---@overload fun(text: string, transform: Mat4, wrap?: number, halign?: HorizontalAlign, valign?: VerticalAlign)
---@overload fun(colortext: table, x?: number, y?: number, z?: number, scale?: number, angle?: number, ax?: number, ay?: number, az?: number, wrap?: number, halign?: HorizontalAlign, valign?: VerticalAlign)
---@overload fun(colortext: table, position: vector, scale?: number, orientation: quaternion, wrap?: number, halign?: HorizontalAlign, valign?: VerticalAlign)
---@overload fun(colortext: table, transform: Mat4, wrap?: number, halign?: HorizontalAlign, valign?: VerticalAlign)
---@param text string
---@param x? number
---@param y? number
---@param z? number
---@param scale? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param wrap? number
---@param halign? HorizontalAlign
---@param valign? VerticalAlign
function Methods:text(text, x, y, z, scale, angle, ax, ay, az, wrap, halign, valign) end

---@overload fun(position: vector, scale: vector, orientation: quaternion, tsegments?: number, psegments?: number)
---@overload fun(transform: Mat4, tsegments?: number, psegments?: number)
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param thickness? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param tsegments? number
---@param psegments? number
function Methods:torus(x, y, z, radius, thickness, angle, ax, ay, az, tsegments, psegments) end

---@overload fun(x: number, y: number, z: number, angle: number, ax: number, ay: number, az: number)
---@overload fun(translation: vector, scale: vector, rotation: quaternion)
---@overload fun(transform: Mat4)
---@param x number
---@param y number
---@param z number
---@param sx number
---@param sy number
---@param sz number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:transform(x, y, z, sx, sy, sz, angle, ax, ay, az) end

---@overload fun(translation: vector)
---@param x number
---@param y number
---@param z number
function Methods:translate(x, y, z) end
