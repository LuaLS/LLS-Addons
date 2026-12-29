---@meta

string = {}

---@param num number
---@return string
function string.comma(num) end

---@param str string
---@param arg2 string
---@return boolean
function string.endsWith(str, arg2) end

---@param str string
---@return string
function string.escapeMarkup(str) end

---@param separator string
---@param str string
---@param patterns? boolean
---@return table
function string.explode(separator, str, patterns) end

---@param time number
---@param format? string
---@return string|table
function string.formattedTime(time, format) end

---@param color Color
---@return string
function string.fromColor(color) end

---@param str string
---@return string
function string.getExtensionFromFilename(str) end

---@param str string
---@return string
function string.getFileFromFilename(str) end

---@param str string
---@return string
function string.getPathFromFilename(str) end

---@param str string
---@return string
function string.javascriptSafe(str) end

---@param str string
---@param num number
---@return string
function string.left(str, num) end

---@param size number
---@return string
function string.niceSize(size) end

---@param time number
---@return string
function string.niceTime(time) end

---@param str string
---@return string
function string.normalizePath(str) end

---@param str string
---@return string
function string.patternSafe(str) end

---@param str string
---@param find string
---@param replace string
---@return string
function string.replace(str, find, replace) end

---@param str string
---@param num number
---@return string
function string.right(str, num) end

---@param str string
---@param index number
---@param replacement string
---@return string
function string.setChar(str, index, replacement) end

---@param str string
---@param separator string
---@return table
function string.split(str, separator) end

---@param str string
---@param start string
---@return boolean
function string.startWith(str, start) end

---@param str string
---@param start string
---@return boolean
function string.startsWith(str, start) end

---@param path string
---@return string
function string.stripExtension(path) end

---@param str string
---@return Color
function string.toColor(str) end

---@param time number
---@return string
function string.toHoursMinutesSeconds(time) end

---@param time number
---@return string
function string.toHoursMinutesSecondsMilliseconds(time) end

---@param time number
---@return string
function string.toMinutesSeconds(time) end

---@param time number
---@return string
function string.toMinutesSecondsMilliseconds(time) end

---@param str string
---@return table
function string.toTable(str) end

---@param str string
---@param char? string
---@return string
function string.trim(str, char) end

---@param str string
---@param char? string
---@return string
function string.trimLeft(str, char) end

---@param str string
---@param char string
---@return string
function string.trimRight(str, char) end

---@param ... any
---@return string
function string.utf8char(...) end

---@param str string
---@param startPos? number
---@param endPos? number
---@return any ...
function string.utf8codepoint(str, startPos, endPos) end

---@param str string
---@return function
function string.utf8codes(str) end

---@param str string
---@return string
function string.utf8force(str) end

---@param str string
---@param startPos? number
---@param endPos? number
---@return number|boolean, number?
function string.utf8len(str, startPos, endPos) end

---@param str string
---@param n number
---@param startPos? number
---@return number
function string.utf8offset(str, n, startPos) end
