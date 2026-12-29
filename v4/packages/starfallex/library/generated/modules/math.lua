---@meta

math = {}

---@param a number
---@param b number
---@return number
function math.angleDifference(a, b) end

---@param current number
---@param target number
---@param change number
---@return number
function math.approach(current, target, change) end

---@param currentAngle number
---@param targetAngle number
---@param rate number
---@return number
function math.approachAngle(currentAngle, targetAngle, rate) end

---@param tDiff number
---@param tPoints table
---@param tMax number
---@return number
function math.bSplinePoint(tDiff, tPoints, tMax) end

---@param r number
---@param v1 Vector
---@param v2 Vector
---@param v3 Vector
---@return Vector
function math.bezierVector(r, v1, v2, v3) end

---@param r number
---@param v1 Vector
---@param v2 Vector
---@param v3 Vector
---@param v4 Vector
---@return Vector
function math.bezierVectorCubic(r, v1, v2, v3, v4) end

---@param str string
---@return number
function math.binToInt(str) end

---@param i number
---@param k number
---@param t number
---@param tinc number
---@return number
function math.calcBSplineN(i, k, t, tinc) end

---@param current number
---@param min number
---@param max number
---@return number
function math.clamp(current, min, max) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function math.distance(x1, y1, x2, y2) end

---@param lineStart Vector
---@param lineEnd Vector
---@param pointPos Vector
---@return number, Vector, number
function math.distanceToLine(lineStart, lineEnd, pointPos) end

---@param fraction number
---@return number
function math.easeInBack(fraction) end

---@param fraction number
---@return number
function math.easeInBounce(fraction) end

---@param fraction number
---@return number
function math.easeInCirc(fraction) end

---@param fraction number
---@return number
function math.easeInCubic(fraction) end

---@param fraction number
---@return number
function math.easeInElastic(fraction) end

---@param fraction number
---@return number
function math.easeInExpo(fraction) end

---@param progress number
---@param easeIn number
---@param easeOut number
---@return number
function math.easeInOut(progress, easeIn, easeOut) end

---@param fraction number
---@return number
function math.easeInOutBack(fraction) end

---@param fraction number
---@return number
function math.easeInOutBounce(fraction) end

---@param fraction number
---@return number
function math.easeInOutCirc(fraction) end

---@param fraction number
---@return number
function math.easeInOutCubic(fraction) end

---@param fraction number
---@return number
function math.easeInOutElastic(fraction) end

---@param fraction number
---@return number
function math.easeInOutExpo(fraction) end

---@param fraction number
---@return number
function math.easeInOutQuad(fraction) end

---@param fraction number
---@return number
function math.easeInOutQuart(fraction) end

---@param fraction number
---@return number
function math.easeInOutQuint(fraction) end

---@param fraction number
---@return number
function math.easeInOutSine(fraction) end

---@param fraction number
---@return number
function math.easeInQuad(fraction) end

---@param fraction number
---@return number
function math.easeInQuart(fraction) end

---@param fraction number
---@return number
function math.easeInQuint(fraction) end

---@param fraction number
---@return number
function math.easeInSine(fraction) end

---@param fraction number
---@return number
function math.easeOutBack(fraction) end

---@param fraction number
---@return number
function math.easeOutBounce(fraction) end

---@param fraction number
---@return number
function math.easeOutCirc(fraction) end

---@param fraction number
---@return number
function math.easeOutCubic(fraction) end

---@param fraction number
---@return number
function math.easeOutElastic(fraction) end

---@param fraction number
---@return number
function math.easeOutExpo(fraction) end

---@param fraction number
---@return number
function math.easeOutQuad(fraction) end

---@param fraction number
---@return number
function math.easeOutQuart(fraction) end

---@param fraction number
---@return number
function math.easeOutQuint(fraction) end

---@param fraction number
---@return number
function math.easeOutSine(fraction) end

---@param value number
---@return number
function math.factorial(value) end

---@param int number
---@return string
function math.intToBin(int) end

---@param t number
---@param from number
---@param to number
---@return number
function math.lerp(t, from, to) end

---@param ratio number
---@param from Angle
---@param to Angle
---@return Angle
function math.lerpAngle(ratio, from, to) end

---@param ratio number
---@param from Vector
---@param to Vector
---@return Vector
function math.lerpVector(ratio, from, to) end

---@param numbers table
---@return number
function math.mean(numbers) end

---@param quat1 Quaternion
---@param quat2 Quaternion
---@param t number
---@return Quaternion
function math.nlerpQuaternion(quat1, quat2, t) end

---@param ang number
---@return number
function math.normalizeAngle(ang) end

---@param min number
---@param max number
---@return number
function math.rand(min, max) end

---@param value number
---@param inMin number
---@param inMax number
---@param outMin number
---@param outMax number
---@return number
function math.remap(value, inMin, inMax, outMin, outMax) end

---@param value number
---@param decimals? number
---@return number
function math.round(value, decimals) end

---@param uniqueName string
---@param Min number
---@param Max number
---@param additionalSeed? number
---@return number
function math.sharedRandom(uniqueName, Min, Max, additionalSeed) end

---@param x number
---@return number
function math.sign(x) end

---@param quat1 Quaternion
---@param quat2 Quaternion
---@param t number
---@return Quaternion
function math.slerpQuaternion(quat1, quat2, t) end

---@param start number
---@param arg2 number
---@param current number
---@return number
function math.timeFraction(start, arg2, current) end

---@param val number
---@param digits? number
---@return number
function math.truncate(val, digits) end

---@param to number
---@param from? number
---@return number
function math.unitConversion(to, from) end
