---@meta

---@class ModelData: Object
local Methods = {}

---@param animation number|string
---@return number
function Methods:getAnimationChannelCount(animation) end

---@return number
function Methods:getAnimationCount() end

---@param animation string|number
---@return number
function Methods:getAnimationDuration(animation) end

---@param animation number
---@param channel number
---@param keyframe number
---@return number, ... number
function Methods:getAnimationKeyframe(animation, channel, keyframe) end

---@param animation string|number
---@param channel number
---@return number
function Methods:getAnimationKeyframeCount(animation, channel) end

---@param index number
---@return string|nil
function Methods:getAnimationName(index) end

---@param animation number
---@param channel number
---@return number
function Methods:getAnimationNode(animation, channel) end

---@param animation string|number
---@param channel number
---@return AnimationProperty
function Methods:getAnimationProperty(animation, channel) end

---@param animation string|number
---@param channel number
---@return SmoothMode
function Methods:getAnimationSmoothMode(animation, channel) end

---@return number
function Methods:getBlendShapeCount() end

---@param index number
---@return string?
function Methods:getBlendShapeName(index) end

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

---@param index number
---@return Image
function Methods:getImage(index) end

---@return number
function Methods:getImageCount() end

---@param material string|number
---@return Lovr.Data.ModelData.GetMaterial.Properties
function Methods:getMaterial(material) end

---@return number
function Methods:getMaterialCount() end

---@param index number
---@return string?
function Methods:getMaterialName(index) end

---@param mesh number
---@return number
function Methods:getMeshBlendShapeCount(mesh) end

---@param mesh number
---@param blendshape number
---@return string?
function Methods:getMeshBlendShapeName(mesh, blendshape) end

---@param mesh number
---@param blendshape number
---@param vertex number
---@return number, number, number, number, number, number, number, number, number
function Methods:getMeshBlendVertex(mesh, blendshape, vertex) end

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
---@param index number
---@return number
function Methods:getMeshIndex(mesh, index) end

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
---@param vertex number
---@return number, number, number, number, number, number, number, number, number, number, number, number, number, number, number, number, number
function Methods:getMeshVertex(mesh, vertex) end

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
---@return number, number, number, number
function Methods:getNodeOrientation(node) end

---@param node string|number
---@return number?
function Methods:getNodeParent(node) end

---@param node string|number
---@return number, number, number, number, number, number, number
function Methods:getNodePose(node) end

---@param node string|number
---@return number, number, number
function Methods:getNodePosition(node) end

---@param node string|number
---@return number, number, number
function Methods:getNodeScale(node) end

---@param node string|number
---@return number|nil
function Methods:getNodeSibling(node) end

---@param node string|number
---@return number?
function Methods:getNodeSkin(node) end

---@param node string|number
---@return number, number, number, number, number, number, number, number, number, number
function Methods:getNodeTransform(node) end

---@return number
function Methods:getRootNode() end

---@return number
function Methods:getSkinCount() end

---@param skin number
---@param joint number
---@return ... number
function Methods:getSkinInverseBindMatrix(skin, joint) end

---@param skin number
---@return table
function Methods:getSkinJoints(skin) end

---@overload fun(mesh: number): number
---@overload fun(mesh: number, part: number): number
---@return number
function Methods:getWidth() end
