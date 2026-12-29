---@meta

---@class Model: Object
local Methods = {}

---@param animation string
---@param time number
---@param blend? number
function Methods:animate(animation, time, blend) end

function Methods:buildRaytracer() end

---@return Model
function Methods:clone() end

---@return number
function Methods:getAnimationCount() end

---@param animation string|number
---@return number
function Methods:getAnimationDuration(animation) end

---@param index number
---@return string|nil
function Methods:getAnimationName(index) end

---@return number
function Methods:getBlendShapeCount() end

---@param index number
---@return string?
function Methods:getBlendShapeName(index) end

---@param blendshape string|number
---@return number
function Methods:getBlendShapeWeight(blendshape) end

---@overload fun(mesh: number): (number, number, number, number, number, number)
---@overload fun(mesh: number, part: number): (number, number, number, number, number, number)
---@return number, number, number, number, number, number
function Methods:getBoundingBox() end

---@overload fun(mesh: number): (number, number, number)
---@overload fun(mesh: number, part: number): (number, number, number)
---@return number, number, number
function Methods:getCenter() end

---@overload fun(mesh: number): number
---@overload fun(mesh: number, part: number): number
---@return number
function Methods:getDepth() end

---@overload fun(mesh: number): (number, number, number)
---@overload fun(mesh: number, part: number): (number, number, number)
---@return number, number, number
function Methods:getDimensions() end

---@overload fun(mesh: number): number
---@overload fun(mesh: number, part: number): number
---@return number
function Methods:getHeight() end

---@deprecated
---@return Buffer
function Methods:getIndexBuffer() end

---@param which string|number
---@return Material
function Methods:getMaterial(which) end

---@return number
function Methods:getMaterialCount() end

---@param index number
---@return string?
function Methods:getMaterialName(index) end

---@deprecated
---@param index number
---@return Mesh
function Methods:getMesh(index) end

---@param mesh number
---@return number
function Methods:getMeshBlendShapeCount(mesh) end

---@param mesh number
---@param blendshape number
---@return string?
function Methods:getMeshBlendShapeName(mesh, blendshape) end

---@return number
function Methods:getMeshCount() end

---@param mesh number
---@return ModelDrawMode
function Methods:getMeshDrawMode(mesh) end

---@param mesh number
---@param part? number
---@return number, number
function Methods:getMeshDrawRange(mesh, part) end

---@param mesh number
---@return number
function Methods:getMeshIndexCount(mesh) end

---@param mesh number
---@param part? number
---@return number|nil
function Methods:getMeshMaterial(mesh, part) end

---@param mesh number
---@return number
function Methods:getMeshPartCount(mesh) end

---@param mesh number
---@return number
function Methods:getMeshVertexCount(mesh) end

---@return string?
function Methods:getMetadata() end

---@param node string|number
---@return number|nil
function Methods:getNodeChild(node) end

---@deprecated
---@param node string|number
---@return number[]
function Methods:getNodeChildren(node) end

---@return number
function Methods:getNodeCount() end

---@param node string|number
---@return number|nil
function Methods:getNodeMesh(node) end

---@param index number
---@return string?
function Methods:getNodeName(index) end

---@param node string|number
---@param origin? OriginType
---@return number, number, number, number
function Methods:getNodeOrientation(node, origin) end

---@param node string|number
---@return number?
function Methods:getNodeParent(node) end

---@param node string|number
---@param origin? OriginType
---@return number, number, number, number, number, number, number
function Methods:getNodePose(node, origin) end

---@param node string|number
---@param space? OriginType
---@return number, number, number
function Methods:getNodePosition(node, space) end

---@param node string|number
---@param origin? OriginType
---@return number, number, number
function Methods:getNodeScale(node, origin) end

---@param node string|number
---@return number|nil
function Methods:getNodeSibling(node) end

---@param node string|number
---@param origin? OriginType
---@return number, number, number, number, number, number, number, number, number, number
function Methods:getNodeTransform(node, origin) end

---@return number
function Methods:getRootNode() end

---@param index number
---@return Texture
function Methods:getTexture(index) end

---@return number
function Methods:getTextureCount() end

---@deprecated
---@return Buffer
function Methods:getVertexBuffer() end

---@overload fun(mesh: number): number
---@overload fun(mesh: number, part: number): number
---@return number
function Methods:getWidth() end

---@return boolean
function Methods:hasJoints() end

---@param node string|number
---@return boolean
function Methods:isNodeVisible(node) end

---@return function, Model, nil
function Methods:meshes() end

function Methods:resetBlendShapes() end

function Methods:resetNodeTransforms() end

---@param blendshape string|number
---@param weight number
function Methods:setBlendShapeWeight(blendshape, weight) end

---@overload fun(node: string|number, orientation: quaternion, blend?: number)
---@param node string|number
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@param blend? number
function Methods:setNodeOrientation(node, angle, ax, ay, az, blend) end

---@overload fun(node: string|number, position: vector, orientation: quaternion, blend?: number)
---@param node string|number
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@param blend? number
function Methods:setNodePose(node, x, y, z, angle, ax, ay, az, blend) end

---@overload fun(node: string|number, position: vector, blend?: number)
---@param node string|number
---@param x number
---@param y number
---@param z number
---@param blend? number
function Methods:setNodePosition(node, x, y, z, blend) end

---@overload fun(node: string|number, scale: vector, blend?: number)
---@param node string|number
---@param sx number
---@param sy number
---@param sz number
---@param blend? number
function Methods:setNodeScale(node, sx, sy, sz, blend) end

---@overload fun(node: string|number, position: vector, scale: vector, orientation: quaternion, blend?: number)
---@overload fun(node: string|number, transform: Mat4, blend?: number)
---@param node string|number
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
---@param blend? number
function Methods:setNodeTransform(node, x, y, z, sx, sy, sz, angle, ax, ay, az, blend) end

---@param node string|number
---@param visible boolean
function Methods:setNodeVisible(node, visible) end
