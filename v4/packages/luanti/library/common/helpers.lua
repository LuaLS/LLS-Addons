---@meta

---@param value any
---@param indent? string
---@return string
function dump(value, indent) end

---@param value any
---@param name? string
---@param seen? table
---@return string
function dump2(value, name, seen) end

---@param x number
---@param y number
---@return number
function math.hypot(x, y) end

---@param x number
---@param tolerance? number
---@return number
function math.sign(x, tolerance) end

---@param x number
---@return number
function math.factorial(x) end

---@param x number
---@return number
function math.round(x) end

---@param x number
---@return boolean
function math.isfinite(x) end

---@param text string
---@param separator? string
---@param includeEmpty? boolean
---@param maxSplits? number
---@param pattern? boolean
---@return string[]
function string.split(text, separator, includeEmpty, maxSplits, pattern) end

---@param text string
---@return string
function string.trim(text) end

---@param format string
---@param ... any
---@return string
function string.pack(format, ...) end

---@param format string
---@param text string
---@param position? number
---@return ... any
function string.unpack(format, text, position) end

---@param format string
---@return number
function string.packsize(format) end

---@generic T: table
---@param value T
---@return T
function table.copy(value) end

---@generic T: table
---@param value T
---@return T
function table.copy_with_metatables(value) end

---@generic T
---@param list T[]
---@param value T
---@return number
function table.indexof(list, value) end

---@generic K,V
---@param source table<K,V>
---@param value V
---@return K?
function table.keyof(source, value) end

---@generic T
---@writes list[]: T
---@param list T[]
---@param other T[]
function table.insert_all(list, other) end

---@generic K,V
---@param source table<K,V>
---@return table<V,K>
function table.key_value_swap(source) end

---@param list table
---@param first? number
---@param last? number
---@param random? fun(min:number,max:number):number
function table.shuffle(list, first, last, random) end

---@param value any
---@return boolean
function core.is_yes(value) end

---@param value number
---@return boolean
function core.is_nan(value) end

---@param uses number
---@param initialWear? number
---@return number
function core.get_tool_wear_after_use(uses, initialWear) end

---@param time number
---@return number
function core.time_to_day_night_ratio(time) end

---@param x string
---@param y string
---@param z string
---@param relativeTo? core.Position
---@return vector.Vector?
function core.parse_coordinates(x, y, z, relativeTo) end

---@param red number
---@param green number
---@param blue number
---@param alpha? number
---@return string
function core.rgba(red, green, blue, alpha) end

---@param spec core.Color
---@return string?
function core.colorspec_to_colorstring(spec) end

---@param spec core.Color
---@return string?
function core.colorspec_to_bytes(spec) end

---@param spec core.Color
---@return {r:number,g:number,b:number,a:number}?
function core.colorspec_to_table(spec) end

---@param color string
---@return string
function core.get_color_escape_sequence(color) end

---@param color string
---@return string
function core.get_background_escape_sequence(color) end

---@param color string
---@param message string
---@return string
function core.colorize(color, message) end

---@param text string
---@return string
function core.strip_foreground_colors(text) end

---@param text string
---@return string
function core.strip_background_colors(text) end

---@param text string
---@return string
function core.strip_colors(text) end

---@param text string
---@return string
function core.strip_escapes(text) end

---@param domain string
---@param text string
---@param ... any
---@return string
function core.translate(domain, text, ...) end

---@param domain string
---@param singular string
---@param plural string
---@param count number
---@param ... any
---@return string
function core.translate_n(domain, singular, plural, count, ...) end

---@param language string
---@param text string
---@return string
function core.get_translated_string(language, text) end

---@alias core.Translator fun(text:string,...:any):string
---@alias core.PluralTranslator fun(singular:string,plural:string,count:number,...:any):string
---@param domain? string
---@return core.Translator,core.PluralTranslator
function core.get_translator(domain) end
