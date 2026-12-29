---@meta

---@class love.BezierCurve: love.Object
local BezierCurve = {}

---@param parameter number
---@return number,number
function BezierCurve:evaluate(parameter) end

---@param index number
---@return number,number
function BezierCurve:getControlPoint(index) end

---@return number
function BezierCurve:getControlPointCount() end

---@return number
function BezierCurve:getDegree() end

---@return love.BezierCurve
function BezierCurve:getDerivative() end

---@param first number
---@param last number
---@return love.BezierCurve
function BezierCurve:getSegment(first, last) end

---@param x number
---@param y number
---@param index? number
function BezierCurve:insertControlPoint(x, y, index) end

---@param index number
function BezierCurve:removeControlPoint(index) end

---@param accuracy? number
---@return number[]
function BezierCurve:render(accuracy) end

---@param first number
---@param last number
---@param accuracy? number
---@return number[]
function BezierCurve:renderSegment(first, last, accuracy) end

---@param angle number
---@param originX? number
---@param originY? number
function BezierCurve:rotate(angle, originX, originY) end

---@param scale number
---@param originX? number
---@param originY? number
function BezierCurve:scale(scale, originX, originY) end

---@param index number
---@param x number
---@param y number
function BezierCurve:setControlPoint(index, x, y) end

---@param dx number
---@param dy number
function BezierCurve:translate(dx, dy) end

---@class love.RandomGenerator: love.Object
local RandomGenerator = {}

---@return number,number
function RandomGenerator:getSeed() end

---@return string
function RandomGenerator:getState() end

---@overload fun(self: love.RandomGenerator, upper: number): number
---@overload fun(self: love.RandomGenerator, lower: number, upper: number): number
---@return number
function RandomGenerator:random() end

---@param stddev? number
---@param mean? number
---@return number
function RandomGenerator:randomNormal(stddev, mean) end

---@param low number
---@param high? number
function RandomGenerator:setSeed(low, high) end

---@param state string
function RandomGenerator:setState(state) end

---@class love.Transform: love.Object
---@operator mul(love.Transform): love.Transform
local Transform = {}

---@param other love.Transform
---@return love.Transform
function Transform:apply(other) end

---@return love.Transform
function Transform:clone() end

---@return number,number,number,number,number,number,number,number,number,number,number,number,number,number,number,number
function Transform:getMatrix() end

---@return love.Transform
function Transform:inverse() end

---@param x number
---@param y number
---@return number,number
function Transform:inverseTransformPoint(x, y) end

---@return boolean
function Transform:isAffine2DTransform() end

---@return love.Transform
function Transform:reset() end

---@param angle number
---@return love.Transform
function Transform:rotate(angle) end

---@param sx number
---@param sy? number
---@return love.Transform
function Transform:scale(sx, sy) end

---@overload fun(self: love.Transform, layout: love.MatrixLayout, matrix: number[]|number[][]): love.Transform
---@overload fun(self: love.Transform, m11: number, m12: number, m13: number, m14: number, m21: number, m22: number, m23: number, m24: number, m31: number, m32: number, m33: number, m34: number, m41: number, m42: number, m43: number, m44: number): love.Transform
---@overload fun(self: love.Transform, layout: love.MatrixLayout, m11: number, m12: number, m13: number, m14: number, m21: number, m22: number, m23: number, m24: number, m31: number, m32: number, m33: number, m34: number, m41: number, m42: number, m43: number, m44: number): love.Transform
---@param matrix number[]|number[][]
---@return love.Transform
function Transform:setMatrix(matrix) end

---@param x? number
---@param y? number
---@param angle? number
---@param sx? number
---@param sy? number
---@param ox? number
---@param oy? number
---@param kx? number
---@param ky? number
---@return love.Transform
function Transform:setTransformation(x, y, angle, sx, sy, ox, oy, kx, ky) end

---@param kx number
---@param ky number
---@return love.Transform
function Transform:shear(kx, ky) end

---@param x number
---@param y number
---@return number,number
function Transform:transformPoint(x, y) end

---@param dx number
---@param dy number
---@return love.Transform
function Transform:translate(dx, dy) end
