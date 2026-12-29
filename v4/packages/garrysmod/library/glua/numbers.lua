---@meta

---@param target number
---@param current number
---@return number
function math.AngleDifference(target, current) end

---@param current number
---@param target number
---@param increment number
---@return number
function math.Approach(current, target, increment) end

---@param current number
---@param target number
---@param increment number
---@return number
function math.ApproachAngle(current, target, increment) end

---@param value number
---@param minimum number
---@param maximum number
---@return number
function math.Clamp(value, minimum, maximum) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function math.Distance(x1, y1, x2, y2) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function math.DistanceSqr(x1, y1, x2, y2) end

---@param fraction number
---@param easeIn number
---@param easeOut number
---@return number
function math.EaseInOut(fraction, easeIn, easeOut) end

---@param angle number
---@return number
function math.NormalizeAngle(angle) end

---@param minimum number
---@param maximum number
---@return number
function math.Rand(minimum, maximum) end

---@param value number
---@param fromMin number
---@param fromMax number
---@param toMin number
---@param toMax number
---@return number
function math.Remap(value, fromMin, fromMax, toMin, toMax) end

---@param value number
---@param decimals? number
---@return number
function math.Round(value, decimals) end

---@param startTime number
---@param endTime number
---@param currentTime number
---@return number
function math.TimeFraction(startTime, endTime, currentTime) end

---@param value number
---@param decimals? number
---@return number
function math.Truncate(value, decimals) end

math.ease = {}

---@param fraction number
---@return number
function math.ease.InBack(fraction) end

---@param fraction number
---@return number
function math.ease.OutBack(fraction) end

---@param fraction number
---@return number
function math.ease.InOutBack(fraction) end

---@param fraction number
---@return number
function math.ease.InBounce(fraction) end

---@param fraction number
---@return number
function math.ease.OutBounce(fraction) end

---@param fraction number
---@return number
function math.ease.InOutBounce(fraction) end

---@param fraction number
---@return number
function math.ease.InCirc(fraction) end

---@param fraction number
---@return number
function math.ease.OutCirc(fraction) end

---@param fraction number
---@return number
function math.ease.InOutCirc(fraction) end

---@param fraction number
---@return number
function math.ease.InCubic(fraction) end

---@param fraction number
---@return number
function math.ease.OutCubic(fraction) end

---@param fraction number
---@return number
function math.ease.InOutCubic(fraction) end

---@param fraction number
---@return number
function math.ease.InElastic(fraction) end

---@param fraction number
---@return number
function math.ease.OutElastic(fraction) end

---@param fraction number
---@return number
function math.ease.InOutElastic(fraction) end

---@param fraction number
---@return number
function math.ease.InExpo(fraction) end

---@param fraction number
---@return number
function math.ease.OutExpo(fraction) end

---@param fraction number
---@return number
function math.ease.InOutExpo(fraction) end

---@param fraction number
---@return number
function math.ease.InQuad(fraction) end

---@param fraction number
---@return number
function math.ease.OutQuad(fraction) end

---@param fraction number
---@return number
function math.ease.InOutQuad(fraction) end

---@param fraction number
---@return number
function math.ease.InQuart(fraction) end

---@param fraction number
---@return number
function math.ease.OutQuart(fraction) end

---@param fraction number
---@return number
function math.ease.InOutQuart(fraction) end

---@param fraction number
---@return number
function math.ease.InQuint(fraction) end

---@param fraction number
---@return number
function math.ease.OutQuint(fraction) end

---@param fraction number
---@return number
function math.ease.InOutQuint(fraction) end

---@param fraction number
---@return number
function math.ease.InSine(fraction) end

---@param fraction number
---@return number
function math.ease.OutSine(fraction) end

---@param fraction number
---@return number
function math.ease.InOutSine(fraction) end
