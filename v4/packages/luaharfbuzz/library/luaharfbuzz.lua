---
---@meta
---The definitions are developed in this repository: https://github.com/LuaCATS/luaharfbuzz

local luaharfbuzz = {}

---
---https://github.com/ufyTeX/luaharfbuzz/blob/master/src/harfbuzz.luadoc

---
---@class LuaHarfBuzzOptions
---@field shapers? string[]
---@field direction? Direction # A `Direction` object representing the object.
---@field script? Script # A `Script` object representing the script.
---@field language? Language # A `Language` object representing the language.
---@field features? string|Feature[] # features to enable, specified as either of the following.
----- comma-separated list of features. See [feature string syntax reference](https://github.com/ufytex/luaharfbuzz/wiki/Feature-Strings)
----- table of `Feature` objects

---
---* Corresponding C source code: [luaharfbuzz.c#L16-L51](https://github.com/TeX-Live/luatex/blob/f52b099f3e01d53dc03b315e1909245c3d5418d3/source/texk/web2c/luatexdir/luaharfbuzz/src/luaharfbuzz/luaharfbuzz.c#L16-L51)
---
---@param font Font
---@param buffer Buffer
---@param features Feature[]
---@param shapers string[]
---@return boolean
function luaharfbuzz.shape_full(font, buffer, features, shapers) end

---
---* Corresponding C source code: [luaharfbuzz.c#L44-L53](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/luaharfbuzz.c#L44-L53)
---
---@return ... string  # for example: `graphite2 ot fallback`
function luaharfbuzz.shapers() end

---
---Wraps `hb_version`
---
---* Corresponding C source code: [luaharfbuzz.c#L39-L42](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/luaharfbuzz.c#L39-L42)
---@return string
function luaharfbuzz.version() end

---
---Wraps `hb_shape`.
---
---* Corresponding C source code: [harfbuzz.lua#L22-L53](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/harfbuzz.lua#L22-L53)
---
---@param font Font # `Font` to use for shaping
---@param buffer Buffer # `Buffer` to shape
---@param options? LuaHarfBuzzOptions
---@return boolean
function luaharfbuzz.shape(font, buffer, options) end

---
---Lua wrapper for `hb_blob_t` type
---
---@class Blob
local Blob = {}
luaharfbuzz.Blob = Blob

---
---Wraps `hb_blob_create`.
---Initializes a new `hb_blob_t`.
---
---* Corresponding C source code: [blob.c#L3-L14](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/blob.c#L3-L14)
---
---@param data string # lua string containing binary or character data.
---
---@return Blob
function Blob.new(data) end

---
---Wraps `hb_blob_create_from_file`.
---Initializes a new `hb_blob_t`.
---
---* Corresponding C source code: [blob.c#L16-L26](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/blob.c#L16-L26)
---
---@param filename string # lua string.
---
---@return Blob
function Blob.new_from_file(filename) end

---
---Wraps `hb_blob_get_length`.
---
---* Corresponding C source code: [blob.c#L28-L33](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/blob.c#L28-L33)
---
---@return integer
function Blob:get_length() end

---
---Wraps `hb_blob_get_data`.
---
---* Corresponding C source code: [blob.c#L35-L44](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/blob.c#L35-L44)
---
---@return string
function Blob:get_data() end

---
---Lua wrapper for `hb_face_t` type
---@class Face
local Face = {}
luaharfbuzz.Face = Face

---
---Wraps `hb_face_create`.
---Initializes a new `hb_face_t` from a `Blob` object.
---
---* Corresponding C source code: [face.c#L28-L45](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L28-L45)
---
---@param blob Blob # `Blob` to read the font from.
---@param font_index? integer # index of font to read.
---
---@return Face|nil
function Face.new_from_blob(blob, font_index) end

---
---Create a new `Face` from a file.
---Makes a call to `Face:new_from_blob` after creating a `Blob` from the
---file contents.
---
---* Corresponding C source code: [face.c#L7-L26](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L7-L26)
---
---@param file string # path to font file.
---@param font_index? integer # index of font to read.
---
---@return Face|nil
function Face.new(file, font_index) end

---
---Wraps `hb_face_collect_unicodes`.
---
---* Corresponding C source code: [face.c#L264-L284](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L264-L284)
---
---@return table # of codepoints supported by the face.
function Face:collect_unicodes() end

---
---Wraps `hb_face_get_glyph_count`.
---@return integer
function Face:get_glyph_count() end

---
---Wraps `hb_face_reference_table`.
---
---@param tag Tag # `Tag` object of the table.
---
---@return Blob # `Blob` object for the face table of `tag`.
function Face:get_table(tag) end

---
---Wraps `hb_face_get_table_tags`.
---
---@return Tag[] # table of `Tag`s representing face table tags.
function Face:get_table_tags() end

---
---Wraps `hb_face_get_upem`.
---
---* Corresponding C source code: [face.c#L286-L291](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L286-L291)
---
---@return integer
function Face:get_upem() end

---
---Wraps `hb_ot_color_has_palettes`.
---
---* Corresponding C source code: [face.c#L293-L298](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L293-L298)
---
---@return boolean
function Face:ot_color_has_palettes() end

---
---Wraps `hb_ot_color_palette_get_count`.
---
---* Corresponding C source code: [face.c#L300-L305](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L300-L305)
---
---@return integer
function Face:ot_color_palette_get_count() end

---
---@class LuaHarfBuzzColor
---@field red integer
---@field green integer
---@field blue integer
---@field alpha integer

---
---Wraps `hb_ot_color_palette_get_colors`.
---
---* Corresponding C source code: [face.c#L307-L347](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L307-L347)
---
---@return LuaHarfBuzzColor[]
function Face:ot_color_palette_get_colors() end

---
---Wraps `hb_ot_color_has_layers`.
---
---* Corresponding C source code: [face.c#L349-L354](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L349-L354)
---@return boolean
function Face:ot_color_has_layers() end

---
---Wraps `hb_ot_color_glyph_get_layers`.
---
---* Corresponding C source code: [face.c#L356-L392](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L356-L392)
---
---@param glyph integer
---@return { glyph: integer, color_index: integer }[]?
function Face:ot_color_glyph_get_layers(glyph) end

---
---Wraps `hb_ot_color_has_png`.
---
---* Corresponding C source code: [face.c#L394-L399](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L394-L399)
---
---@return boolean
function Face:ot_color_has_png() end

---
---Wraps `hb_ot_layout_table_get_script_tags`.
---
---* Corresponding C source code: [face.c#L126-L156](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L126-L156)
---
---@return Tag[]
function Face:ot_layout_get_script_tags() end

---
---Wraps `hb_ot_layout_script_get_language_tags`.
---
---* Corresponding C source code: [face.c#L158-L189](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L158-L189)
---
---@return Tag[]
function Face:ot_layout_get_language_tags() end

---
---Wraps `hb_ot_layout_language_get_feature_tags`.
---
---* Corresponding C source code: [face.c#L191-L223](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L191-L223)
---
---@return Tag[]
function Face:ot_layout_get_feature_tags() end

---
---Wraps `hb_ot_layout_table_find_script`.
---
---* Corresponding C source code: [face.c#L225-L235](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L225-L235)
---
---@return boolean found
---@return integer index
function Face:ot_layout_find_script() end

---
---Wraps `hb_ot_layout_script_find_language`.
---
---* Corresponding C source code: [face.c#L237-L248](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L237-L248)
---
---@return boolean found
---@return integer index
function Face:ot_layout_find_language() end

---
---Wraps `hb_ot_layout_language_find_feature`.
---
---* Corresponding C source code: [face.c#L250-L262](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/face.c#L250-L262)
---
---@return boolean found
---@return integer index
function Face:ot_layout_find_feature() end

---
---Lua wrapper for `hb_font_t` type
---
---@class Font
local Font = {}
luaharfbuzz.Font = Font

---
---Wraps `hb_font_create`, and sets up some defaults for scale and shaping functions.
---Initializes a new `hb_font_t` from a `Face` object. Sets the default scale
---to the face’s upem value, and sets the font shaping functions by
---calling `hb_ot_font_set_funcs` on it.
---
---@param face Face # `Face` object.
---@return Font
function Font.new(face) end

---
---Wraps `hb_font_get_scale`.
---
---* Corresponding C source code: [font.c#L31-L40](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/font.c#L31-L40)
---
---@return integer # x-scale of the font.
---@return integer # y-scale of the font.
function Font:get_scale() end

---
---Wraps `hb_font_set_scale`.
---
---* Corresponding C source code: [font.c#L22-L29](https://github.com/ufyTeX/luaharfbuzz/blob/b3bdf5dc7a6e3f9b674226140c3dfdc73d2970cd/src/luaharfbuzz/font.c#L22-L29)
---
---@param x_scale integer # desired x-scale of font.
---@param y_scale integer # desired y-scale of font.
function Font:set_scale(x_scale, y_scale) end

---
---@class FontExtens
---@field ascender integer # typographic ascender.
---@field descender integer # typographic descender.
---@field line_gap integer # line spacing gap.

---
---Wraps `hb_font_get_h_extents`.
---
---@param glyph integer # index inside the font.
---
---@return FontExtens|nil # font extents table for horizontal direction, contains the following or `nil` if HarfBuzz fails to load font extents:
function Font:get_h_extents(glyph) end

---
---Wraps `hb_font_get_v_extents`.
---
---@param glyph integer # index inside the font.
---
---@return FontExtens|nil # font extents table for vertical direction, similar to `Font:get_h_extents`, or `nil` if HarfBuzz fails to load font extents:
function Font:get_v_extents(glyph) end

---
---@class GlyphExtens
---@field x_bearing integer # left side of glyph from origin.
---@field y_bearing integer # top side of glyph from origin.
---@field width integer # distance from left to right side.
---@field height integer # distance from top to bottom side.

---
---Wraps `hb_font_get_glyph_extents`.
---
---@param glyph integer # index inside the font.
---
---@return GlyphExtens|nil # extents table contains the following or `nil` if HarfBuzz fails to
---load glyph extents
function Font:get_glyph_extents(glyph) end

---
---Wraps `hb_font_get_glyph_name`.
---
---@param glyph integer # index inside the font.
---
---@return string? # name of the glyph or nil.
function Font:get_glyph_name(glyph) end

---
---Wraps `hb_font_get_glyph_from_name`.
---
---@param name string # name of the glyph.
---
---@return integer? # glyph index inside the font or nil.
function Font:get_glyph_from_name(name) end

---
---Wraps `hb_font_get_glyph_h_advance`.
---
---@param glyph integer # glyph index inside the font.
---
---@return integer # advance glyph advance of the glyph in horizontal direction.
function Font:get_glyph_h_advance(glyph) end

---
---Wraps `hb_font_get_glyph_v_advance`.
---
---@param glyph integer # glyph index inside the font.
---
---@return integer # advance glyph advance of the glyph in vertical direction.
function Font:get_glyph_v_advance(glyph) end

---
---Wraps `hb_font_get_nominal_glyph`.
---
---@param codepoint integer
---
---@return integer|nil # glyph index or `nil` if `codepoint` is not supported by the font.
function Font:get_nominal_glyph(codepoint) end

---
---Wraps `hb_ot_color_glyph_get_png`.
---@param glyph integer
---@return Blob?
function Font:ot_color_glyph_get_png(glyph) end

---
---Lua wrapper for `hb_buffer_t` type.
---@class Buffer
local Buffer = {}
luaharfbuzz.Buffer = Buffer

---
---Wraps `hb_buffer_create`.
---@return Buffer
function Buffer.new() end

---
---Wraps `hb_buffer_add_utf8`.
---
---@param text string # UTF8 encoded string.
---@param item_offset? integer
---@param item_length? integer
function Buffer:add_utf8(text, item_offset, item_length) end

---
---Wraps `hb_buffer_add_codepoints`.
---
---@param text integer[] # with codepoints as lua numbers.
---@param item_offset? integer
---@param item_length? integer
function Buffer:add_codepoints(text, item_offset, item_length) end

---
---Wraps `hb_buffer_set_direction`.
---
---@param dir Direction # A `Direction` object.
function Buffer:set_direction(dir) end

---
---Wraps `hb_buffer_get_direction`.
---
---@return Direction # A `Direction` object.
function Buffer:get_direction() end

---
---Wraps `hb_buffer_set_script`.
---
---@param script Script # A `Script` object.
function Buffer:set_script(script) end

---
---Wraps `hb_buffer_get_script`.
---
---@return Script # A `Script` object.
function Buffer:get_script() end

---
---Wraps `hb_buffer_set_language`.
---
---@param lang Language A `Language` object
function Buffer:set_language(lang) end

---
---Wraps `hb_buffer_get_language`.
---
---@return Language # A `Language` object
function Buffer:get_language() end

---
---Wraps `hb_buffer_reverse`.
function Buffer:reverse() end

---
---Wraps `hb_buffer_get_length`.
---@return integer
function Buffer:get_length() end

---
---Wraps `hb_buffer_get_cluster_level`.
---
---@return integer level # see Cluster Levels
function Buffer:get_cluster_level() end

---
---Wraps `hb_buffer_set_cluster_level`.
---
---@param level integer # see Cluster Levels
function Buffer:set_cluster_level(level) end

---
---Wraps `hb_buffer_guess_segment_properties`.
function Buffer:guess_segment_properties() end

---
---containing data for each glyph, in a nested table. Each nested
---table contains the following:
---@class Glyph
---@field x_advance number # horizontal advance.
---@field y_advance number # vertical advance.
---@field x_offset number # horizontal displacement.
---@field y_offset number # vertical displacement.
---@field cluster integer # glyph cluster index within input.
---@field codepoint integer # glyph index inside the font _(this field name is a bit misleading, but that’s what Harfbuzz uses)_.
---@field flags number # glyph flags

---
---Helper method to get shaped glyph data.
---Calls `hb_buffer_get_glyph_infos`, `hb_buffer_get_glyph_positions` and
---`hb_glyph_info_get_glyph_flags`, and assembles the data into a Lua table.
---
---@return Glyph[]
function Buffer:get_glyphs() end

---
---Cluster Levels.
---See [Harfbuzz docs](http://behdad.github.io/harfbuzz/clusters.html) for more details
---about what each of these levels mean.
---
---Wraps `HB_BUFFER_CLUSTER_LEVEL_MONOTONE_GRAPHEMES`.
Buffer.CLUSTER_LEVEL_MONOTONE_GRAPHEMES = 0

---
---Wraps `HB_BUFFER_CLUSTER_LEVEL_MONOTONE_CHARACTERS`.
Buffer.CLUSTER_LEVEL_MONOTONE_CHARACTERS = 1

---
---Wraps `HB_BUFFER_CLUSTER_LEVEL_CHARACTERS`.
Buffer.CLUSTER_LEVEL_CHARACTERS = 2

---
---Wraps `HB_BUFFER_CLUSTER_LEVEL_DEFAULT`.
Buffer.CLUSTER_LEVEL_DEFAULT = 0

---
---Wraps `HB_GLYPH_FLAG_UNSAFE_TO_BREAK`.
Buffer.GLYPH_FLAG_UNSAFE_TO_BREAK = 1

---
---Wraps `HB_GLYPH_FLAG_DEFINED`.
Buffer.GLYPH_FLAG_DEFINED = 3

---
---Lua wrapper for `hb_feature_t` type
---
---@class Feature
local Feature = {}
luaharfbuzz.Feature = Feature

---
---Wraps `hb_feature_from_string`
---@param feature_string string # See [feature string syntax reference](https://github.com/ufytex/luaharfbuzz/wiki/Feature-Strings)
---@return Feature?
function Feature.new(feature_string) end

---
---Wraps `hb_feature_to_string`.
---Enables nice output with `tostring(…)`.
---@return string
function Feature:__tostring() end

---
---Lua wrapper for `hb_tag_t` type.
---
---@class Tag
local Tag = {}
luaharfbuzz.Tag = Tag

---
---Wraps `hb_tag_from_string`.
---
---@param s string # to be converted to a `Tag` object.
---
---@return Tag # a `Tag` object.
function Tag.new(s) end

---
---Wraps `hb_tag_to_string`. Enable nice output with `tostring(…)`.
---
---@return string # Returns a string representation for the tag object.
function Tag:__to_string() end

---
---Enables equality comparisions with `==` between two tags.
---
---@return boolean# `true` or `false` depending on whether the two tags are equal.
function Tag:__eq() end

---
---Lua wrapper for `hb_script_t` type.
---
---@class Script
local Script = {}
luaharfbuzz.Script = Script

---
---Wraps `hb_script_from_string`.
---
---@param script string # 4-letter script code according to the [ISO 15924 standard](http://www.unicode.org/iso15924/iso15924-num.html).
---
---@return Script # a `Script` object.
function Script.new(script) end

---
---Wraps `hb_script_from_iso15924_tag`
---
---* HarfBuzz online documentation: [harfbuzz-hb-common.html#hb-script-from-iso15924-tag](https://harfbuzz.github.io/harfbuzz-hb-common.html#hb-script-from-iso15924-tag)
---
---@param tag Tag # a `Tag` object representing a [ISO 15924 script](http://www.unicode.org/iso15924/iso15924-num.html).
---@return Script
function Script.from_iso15924_tag(tag) end

---
---Wraps `hb_script_to_iso15924_tag`.
---
---* HarfBuzz online documentation: [harfbuzz-hb-common.html#hb-script-to-iso15924-tag](https://harfbuzz.github.io/harfbuzz-hb-common.html#hb-script-to-iso15924-tag)
---
---@return Tag # a `Tag` object representing the script.
function Script:to_iso15924_tag() end

---
---Enable nice output with `tostring(…)`
---
---@return string # Returns a 4-letter [ISO 15924 script code](http://www.unicode.org/iso15924/iso15924-num.html) for the script object.
function Script:__to_string() end

---
---Enables equality comparisions with `==` between two scripts.
---@return boolean `true` or `false` depending on whether the two scripts are equal.
function Script:__eq() end

---
---Predefined Script Codes.
---Predefined directions that correspond to their original definitions in Harfbuzz.
---@section

---
---Wraps `HB_SCRIPT_COMMON`.
---
---* [HarfBuzz online documentation](https://harfbuzz.github.io/harfbuzz-hb-common.html#HB-SCRIPT-COMMON:CAPS)
Script.COMMON = "Zyyy"

---
---Wraps `HB_SCRIPT_INHERITED`.
---
---* [HarfBuzz online documentation](https://harfbuzz.github.io/harfbuzz-hb-common.html#HB-SCRIPT-INHERITED:CAPS)
Script.INHERITED = "Zinh"

---
---Wraps `HB_SCRIPT_UNKNOWN`.
---
---* [HarfBuzz online documentation](https://harfbuzz.github.io/harfbuzz-hb-common.html#HB-SCRIPT-UNKNOWN:CAPS)
Script.UNKNOWN = "Zzzz"

---
---Wraps `HB_SCRIPT_INVALID`.
---
---* [HarfBuzz online documentation](https://harfbuzz.github.io/harfbuzz-hb-common.html#HB-SCRIPT-INVALID:CAPS)
Script.INVALID = "No script set"

---
---Lua wrapper for `hb_direction_t` type.
---@class Direction
local Direction = {}
luaharfbuzz.Direction = Direction

---
---Wraps `hb_direction_from_string`.
---@param dir `ltr`|`rtl`|`ttb`|`btt`|`invalid` # can be one of `ltr`, `rtl`, `ttb`, `btt` or `invalid`.
---
---@return Direction # a `Direction` object.
function Direction.new(dir) end

---
---Wraps `hb_direction_to_string`. Enable nice output with `tostring(…)`.
---
---@return string # Returns a string representation for direction.
function Direction:__to_string() end

---
---Enables equality comparisions with `==` between two directions.
---
---@return boolean # `true` or `false` depending on whether the two tags are equal.
function Direction:__eq() end

---
---Wraps `HB_DIRECTION_IS_VALID`.
---
---@return boolean # a boolean value
function Direction:is_valid() end

---
---Wraps `HB_DIRECTION_IS_HORIZONTAL`.
---
---@return boolean # a boolean value
function Direction:is_horizontal() end

---
---Wraps `HB_DIRECTION_IS_VERTICAL`.
---
---@return boolean # a boolean value
function Direction:is_vertical() end

---
---Wraps `HB_DIRECTION_IS_FORWARD`.
---
---@return boolean # a boolean value
function Direction:is_forward() end

---
---Wraps `HB_DIRECTION_IS_BACKWARD`.
---
---@return boolean # a boolean value
function Direction:is_backward() end

---
---Wraps `HB_DIRECTION_LTR`.
---
---Predefined directions that correspond to their original definitions in Harfbuzz.
---@type integer|nil
luaharfbuzz.Direction.LTR = 4

---
---Wraps `HB_DIRECTION_RTL`.
---
---Predefined directions that correspond to their original definitions in Harfbuzz.
---@type integer|nil
luaharfbuzz.Direction.RTL = 0

---
---Wraps `HB_DIRECTION_TTB`.
---
---Predefined directions that correspond to their original definitions in Harfbuzz.
---@type integer|nil
luaharfbuzz.Direction.TTB = 0

---
---Wraps `HB_DIRECTION_LTR`.
---
---Predefined directions that correspond to their original definitions in Harfbuzz.
---@type integer|nil
luaharfbuzz.Direction.BTT = 0

---
---Lua wrapper for `hb_language_t` type.
---@class Language
local Language = {}
luaharfbuzz.Language = Language

---
---Wraps `hb_language_from_string`.
---@param lang string [three-letter language tag](http://www.microsoft.com/typography/otspec/languagetags.htm) to be converted to a `Language` object.
---@return Language # a `Language` object.
function Language.new(lang) end

---
---Wraps `hb_language_to_string`. Enable nice output with `tostring(…)`.
---
---@return string # Returns a string representation for the language object.
function Language:__to_string() end

---
---Enables equality comparisions with `==` between two languages.
---
---@return boolean # `true` or `false` depending on whether the two languages are equal.
function Language:__eq() end

---
---Wraps `HB_LANGUAGE_INVALID`.
Language.INVALID = true

---
---Unicode functions.
---@class unicode
local unicode = {}
luaharfbuzz.unicode = unicode

---
---Wraps `hb_unicode_script`
---@param char integer # Unicode codepoint
---@return Script # a `Script` object.
function unicode.script(char) end

---
---Predefined Name IDs.
---Predefined OpenType 'name' table name identifier.
---@class ot
---@field NAME_ID_COPYRIGHT string # Wraps `HB_OT_NAME_ID_COPYRIGHT`
---@field NAME_ID_FONT_FAMILY string # Wraps `HB_OT_NAME_ID_FONT_FAMILY`
---@field NAME_ID_FONT_SUBFAMILY string # Wraps `HB_OT_NAME_ID_FONT_SUBFAMILY`
---@field NAME_ID_UNIQUE_ID string # Wraps `HB_OT_NAME_ID_UNIQUE_ID`
---@field NAME_ID_FULL_NAME string # Wraps `HB_OT_NAME_ID_FULL_NAME`
---@field NAME_ID_VERSION_STRING string # Wraps `HB_OT_NAME_ID_VERSION_STRING`
---@field NAME_ID_POSTSCRIPT_NAME string # Wraps `HB_OT_NAME_ID_POSTSCRIPT_NAME`
---@field NAME_ID_TRADEMARK string # Wraps `HB_OT_NAME_ID_TRADEMARK`
---@field NAME_ID_MANUFACTURER string # Wraps `HB_OT_NAME_ID_MANUFACTURER`
---@field NAME_ID_DESIGNER string # Wraps `HB_OT_NAME_ID_DESIGNER`
---@field NAME_ID_DESCRIPTION string # Wraps `HB_OT_NAME_ID_DESCRIPTION`
---@field NAME_ID_VENDOR_URL string # Wraps `HB_OT_NAME_ID_VENDOR_URL`
---@field NAME_ID_DESIGNER_URL string # Wraps `HB_OT_NAME_ID_DESIGNER_URL`
---@field NAME_ID_LICENSE string # Wraps `HB_OT_NAME_ID_LICENSE`
---@field NAME_ID_LICENSE_URL string # Wraps `HB_OT_NAME_ID_LICENSE_URL`
---@field NAME_ID_TYPOGRAPHIC_FAMILY string # Wraps `HB_OT_NAME_ID_TYPOGRAPHIC_FAMILY`
---@field NAME_ID_TYPOGRAPHIC_SUBFAMILY string # Wraps `HB_OT_NAME_ID_TYPOGRAPHIC_SUBFAMILY`
---@field NAME_ID_MAC_FULL_NAME string # Wraps `HB_OT_NAME_ID_MAC_FULL_NAME`
---@field NAME_ID_SAMPLE_TEXT string # Wraps `HB_OT_NAME_ID_SAMPLE_TEXT`
---@field NAME_ID_CID_FINDFONT_NAME string # Wraps `HB_OT_NAME_ID_CID_FINDFONT_NAME`
---@field NAME_ID_WWS_FAMILY string # Wraps `HB_OT_NAME_ID_WWS_FAMILY`
---@field NAME_ID_WWS_SUBFAMILY string # Wraps `HB_OT_NAME_ID_WWS_SUBFAMILY`
---@field NAME_ID_LIGHT_BACKGROUND string # Wraps `HB_OT_NAME_ID_LIGHT_BACKGROUND`
---@field NAME_ID_DARK_BACKGROUND string # Wraps `HB_OT_NAME_ID_DARK_BACKGROUND`
---@field NAME_ID_VARIATIONS_PS_PREFIX string # Wraps `HB_OT_NAME_ID_VARIATIONS_PS_PREFIX`
---@field NAME_ID_INVALID string # Wraps `HB_OT_NAME_ID_INVALID`
---@field LAYOUT_NO_SCRIPT_INDEX string # Wraps `HB_OT_LAYOUT_NO_SCRIPT_INDEX`
---@field LAYOUT_NO_FEATURE_INDEX string # Wraps `HB_OT_LAYOUT_NO_FEATURE_INDEX`
---@field LAYOUT_DEFAULT_LANGUAGE_INDEX string # Wraps `HB_OT_LAYOUT_DEFAULT_LANGUAGE_INDEX`
---@field LAYOUT_NO_VARIATIONS_INDEX string # Wraps `HB_OT_LAYOUT_NO_VARIATIONS_INDEX`
local ot = {}
luaharfbuzz.ot = ot

return luaharfbuzz
