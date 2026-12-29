---@meta

--=== ws2812_effects ===

---@class ws2812_effects
ws2812_effects = {}

---Initialize the effects library with the provided buffer\
---for the connected LED strip.
---@param buffer pixbuffer @"is a `pixbuf.buffer` for the connected strip.  \nIt must be a basic `pixbuf` and not a slice of an underlying buffer."
---@return nil
function ws2812_effects.init(buffer) end

---Start the animation effect.
---@return nil
function ws2812_effects.start() end

---Stop the animation effect.
---@return nil
function ws2812_effects.stop() end

---Set the brightness.
---@param brightness integer @brightness between 0 and 255
---@return nil
function ws2812_effects.set_brightness(brightness) end

---Set the color.
---@param g integer @is the green value between 0 and 255
---@param r integer @is the red value between 0 and 255
---@param b integer @is the blue value between 0 and 255
---@param w? integer @(optional) is the white value between 0 and 255
---@return nil
function ws2812_effects.set_color(g, r, b, w) end

---Set the speed.
---@param speed integer @speed between 0 and 255
---@return nil
function ws2812_effects.set_speed(speed) end

---Get current speed.
---@return integer speed @between 0 and 255
---@nodiscard
function ws2812_effects.get_speed() end

---Set the delay between two effect steps in milliseconds.
---@param delay number @is the delay in milliseconds, minimum 10ms
---@return nil
function ws2812_effects.set_delay(delay) end

---Get current delay.
---@return number delay @is the current effect delay in milliseconds
---@nodiscard
function ws2812_effects.get_delay() end

---@alias effect_mode string
---| "static" fills the buffer with the color set through `ws2812_effects.set_color()`
---| "blink" fills the buffer with the color set through `ws2812_effects.set_color()` and starts blinking
---| "gradient" fills the buffer with a gradient defined by the color values provided with the `effect_param`. This parameter must be a string containing the color values with same pixel size as the current buffer configuration. Minimum two colors must be provided. If more are provided, the strip is split in equal parts and the colors are used as intermediate colors. The gradient is calculated based on HSV color space, so no greyscale colors are supported as those cannot be converted to HSV.
---| "gradient_rgb" similar to `gradient` but uses simple RGB value interpolation instead of conversions to the HSV color space.
---| "random_color" fills the buffer completely with a random color and changes this color constantly
---| "rainbow" animates through the full color spectrum, with the entire strip having the same color
---| "rainbow_cycle" fills the buffer with a rainbow gradient. The optional second parameter states the number of repetitions (integer).
---| "flicker" fills the buffer with the color set through `ws2812_effects.set_color()` and begins random flickering of pixels with a maximum flicker amount defined by the second parameter (integer, e.g. 50 to flicker with 50/255 of the color)
---| "fire" is a fire flickering effect
---| "fire_soft" is a soft fire flickering effect
---| "fire_intense" is an intense fire flickering effect
---| "halloween" fills the strip with purple and orange pixels and circles them
---| "circus_combustus" fills the strip with red/white/black pixels and circles them
---| "larson_scanner" is the K.I.T.T. scanner effect, based on the color set through `ws2812_effects.set_color()`
---| "color_wipe" fills the strip pixel by pixel with the color set through `ws2812_effects.set_color()` and then starts turning pixels off again from beginning to end.
---| "random_dot" sets random dots to the color set through `ws2812_effects.set_color()` and fades them out again
---| "cycle" takes the buffer as-is and cycles it. With the second parameter it can be defined how many pixels the shift will be. Negative values shift to opposite direction.

---Set the active effect mode.
---@param mode effect_mode @is the effect mode as a string
---@param effect_param? integer|string @is an optional effect parameter. See the effect modes for further explanations.
---@return nil
function ws2812_effects.set_mode(mode, effect_param) end
