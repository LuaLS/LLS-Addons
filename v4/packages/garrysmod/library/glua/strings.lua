---@meta

---@param value number
---@param separator? string
---@return string
function string.Comma(value, separator) end

---@param text string
---@param suffix string
---@return boolean
function string.EndsWith(text, suffix) end

---@param separator string
---@param text string
---@param usePattern? boolean
---@return string[]
function string.Explode(separator, text, usePattern) end

---@overload fun(seconds: number, format: string): string
---@param seconds number
---@return {h: number, m: number, s: number, ms: number}
function string.FormattedTime(seconds) end

---@param color Color
---@return string
function string.FromColor(color) end

---@param text string
---@param index number
---@return string
function string.GetChar(text, index) end

---@param path string
---@return string?
function string.GetExtensionFromFilename(path) end

---@param path string
---@return string
function string.GetFileFromFilename(path) end

---@param path string
---@return string
function string.GetPathFromFilename(path) end

---@param separator string
---@param values string[]
---@return string
function string.Implode(separator, values) end

---@param text string
---@return string
function string.JavascriptSafe(text) end

---@param text string
---@param count number
---@return string
function string.Left(text, count) end

---@param bytes number
---@return string
function string.NiceSize(bytes) end

---@param seconds number
---@return string
function string.NiceTime(seconds) end

---@param text string
---@return string
function string.PatternSafe(text) end

---@param text string
---@param search string
---@param replacement string
---@return string
function string.Replace(text, search, replacement) end

---@param text string
---@param count number
---@return string
function string.Right(text, count) end

---@param text string
---@param index number
---@param replacement string
---@return string
function string.SetChar(text, index, replacement) end

---@param text string
---@param separator string
---@return string[]
function string.Split(text, separator) end

---@param text string
---@param prefix string
---@return boolean
function string.StartWith(text, prefix) end

---@param text string
---@param prefix string
---@return boolean
function string.StartsWith(text, prefix) end

---@param path string
---@return string
function string.StripExtension(path) end

---@param text string
---@return Color
function string.ToColor(text) end

---@param seconds number
---@return string
function string.ToMinutesSeconds(seconds) end

---@param seconds number
---@return string
function string.ToMinutesSecondsMilliseconds(seconds) end

---@param text string
---@return string[]
function string.ToTable(text) end

---@param text string
---@param characters? string
---@return string
function string.Trim(text, characters) end

---@param text string
---@param characters? string
---@return string
function string.TrimLeft(text, characters) end

---@param text string
---@param characters? string
---@return string
function string.TrimRight(text, characters) end
