---@meta

--=== pixbuf ===

---@class pixbuf
---@field FADE_IN integer
---@field FADE_OUT integer
---@field SHIFT_LOGICAL integer
---@field SHIFT_CIRCULAR integer
pixbuf = {}

---@class pixbuffer
local pixbuffer = {}

---Allocate a new memory buffer to store led values.
---@param numberOfLeds integer @length of the led strip (in pixels)
---@param numberOfChannels integer @the channel count (bytes per pixel)
---@return pixbuffer @pixbuf.buffer object
---@nodiscard
function pixbuf.newBuffer(numberOfLeds, numberOfChannels) end

---Return the value at the given position, in native\
---strip color order.
---@param index integer @position in the buffer (1 for first led)
---@return integer ...
function pixbuffer:get(index) end

---Set the value at the given position, in native strip color order.
---@param index integer @position in the buffer (1 for the first led)
---@param payload integer|table|string @payload of the color. Payload could be:
--- - `number, number, ...` passing as many colors as required by the array type
--- - `table` should contain one value per color required by the array type
--- - `string` with a natural multiple of the colors required by the array type
---**string** inputs may be used to set multiple consecutive pixels!
---@param ... integer
---@return pixbuffer
function pixbuffer:set(index, payload, ...) end

---Return the size of the buffer in number of LEDs.
---@return integer
---@nodiscard
function pixbuffer:size() end

---Return the buffer's channel count.
---@return integer
---@nodiscard
function pixbuffer:channels() end

---Fill the buffer with the given color.\
---The number of given bytes must match the channel count of the buffer.
---@param ... integer @bytes for each channel
---@return pixbuffer @The buffer
function pixbuffer:fill(...) end

---Returns the contents of the buffer (the pixel values) as a string.\
---This can then be saved to a file or sent over a network and\
---may be fed back to` pixbuf.buffer:set()`.
---@return string @A string containing the pixel values.
---@nodiscard
function pixbuffer:dump() end

---Inserts a string (or a pixbuf) into another buffer with an offset.\
---The buffer must be of the same type or an error will be thrown.
---@param source string|pixbuffer @"The pixel values to be set into the buffer.  \n This is either a string or a pixbuf."
---@param offset? integer @"(optional) the offset where the source is to be placed  \n  in the buffer. Default is 1. Negative values can be used."
---@return nil
function pixbuffer:replace(source, offset) end

---This is a general method that loads data into a buffer that is a linear combination of data from other buffers. It can be used to copy a buffer or,
---more usefully, do a cross fade. The pixel values are computed as integers and then range limited to [0, 255]. This means that negative
---factors work as expected, and that the order of combining buffers does not matter.
---@param factor1 number @"This is the factor that the contents of buffer1 are multiplied by.  \n This factor is scaled by a factor of 256. Thus factor1 value of 256 is a factor of 1.0."
---@param buffer1 any @This is the source buffer. It must be of the same shape as the destination buffer.
---@return nil
function pixbuffer:mix(factor1, buffer1, ...) end

---Like `pixbuf.buffer:mix()` but treats the first channel as a scaling, 5-bit intensity value.\
---The buffers must all have four channels. This is mostly useful for APA102 LEDs.
---@param factor1 number @"This is the factor that the contents of buffer1 are multiplied by.  \n This factor is scaled by a factor of 256. Thus factor1 value of 256 is a factor of 1.0."
---@param buffer1 any @This is the source buffer. It must be of the same shape as the destination buffer.
---@return nil
function pixbuffer:mix4I5(factor1, buffer1, ...) end

---Computes the total energy requirement for the buffer. This is merely the total sum of all the pixel values (which assumes that each color in each
---pixel consumes the same amount of power). A real WS2812 (or WS2811) has three constant current drivers of 20mA -- one for each of R, G and B. The
---pulse width modulation will cause the *average* current to scale linearly with pixel value.
---@return integer @An integer which is the sum of all the pixel values.
---@nodiscard
function pixbuffer:power() end

---Like `pixbuf.buffer:power()` but treats the first\
---channel as a scaling intensity value.
---@return integer @An integer which is the sum of all the pixel values.
---@nodiscard
function pixbuffer:powerI() end

---Fade in or out. Defaults to out. Multiply or divide each byte of each led with/by\
---the given value.
---@param value number @value by which to divide or multiply each byte
---@param direction? integer|`pixbuf.FADE_IN`|`pixbuf.FADE_OUT` @(optional) Defaults to pixbuf.FADE_OUT
---@return nil
function pixbuffer:fade(value, direction) end

---Like `pixbuf.buffer:fade()` but treats the first\
---channel as a scaling intensity value.
---@param value number @value by which to divide or multiply each byte
---@param direction? integer|`pixbuf.FADE_IN`|`pixbuf.FADE_OUT` @(optional) Defaults to pixbuf.FADE_OUT
---@return nil
function pixbuffer:fadeI(value, direction) end

---Shift the content of (a piece of) the buffer in positive or negative direction. This allows simple animation effects.\
---A slice of the buffer can be specified by using the standard start and end offset Lua notation. Negative values count backwards from the end of the buffer.
---@param value number @number of pixels by which to rotate the buffer. Positive values rotate forwards, negative values backwards.
---@param mode? integer @(optional) is the shift mode to use.
---|>`pixbuf.SHIFT_LOGICAL` #the freed pixels are set to 0 (off).
---|`pixbuf.SHIFT_CIRCULAR` #the buffer is treated like a ring buffer, inserting the pixels falling out on one end again on the other end
---@param i? integer @(optional) is the first offset in the buffer to be affected. Negative values are permitted and count backwards from the end. Default is 1.
---@param j? integer @(optional) is the last offset in the buffer to be affected. Negative values are permitted and count backwards from the end. Default is -1.
---@return nil
function pixbuffer:shift(value, mode, i, j) end

---This implements the extraction function like string.sub.\
---The indexes are in leds and all the same rules apply.
---@param i integer @"This is the start of the extracted data.  \n Negative values can be used."
---@param j? integer @"(optional) This is the end of the extracted data.  \n Negative values can be used. The default is -1."
---@return pixbuffer @A buffer containing the extracted piece.
---@nodiscard
function pixbuffer:sub(i, j) end

---Map a function across each pixel of one, or zip a function along two, pixbuf(s), storing into the buffer on which it is called.
---@param f function @"This is the mapping function; it is applied for each pixel to all channels of buffer1 and all channels of `buffer2`,  \n if given. It must return a value for each channel of the output buffer, `buffer0`."
---@param buffer1? pixbuffer @(optional) The first source buffer. Defaults to `buffer0`.
---@param start1? integer @"(optional) This is the start of the mapped range of `buffer1`. Negative values can be used and will be interpreted as  \n before the end of `buffer1`. The default is 1."
---@param end1? integer @(optional) This is the end of the mapped range. Negative values can be used. The default is -1 (i.e., the end of `buffer1`).
---@param buffer2? pixbuffer @(optional) is a second buffer, for zip operations
---@param start2? integer @(optional) This is the start of the mapped range within `buffer2`. Negative values can be used and will be interpreted as before the end of `buffer2`. The default is 1.
---@return pixbuffer buffer0 @buffer0
---`buffer0` must have sufficient room to recieve all pixels from `start1` to `end1` (which is true of the defaults, when `buffer1` is `buffer0` and `start1` is 1 and `end1` is -1).  `buffer2`, if given, must have sufficient pixels after `start2`.
---@nodiscard
function pixbuffer:map(f, buffer1, start1, end1, buffer2, start2) end

---If this buffer is a view of another buffer, return that other buffer.\
---Otherwise return `nil`.\
---See the [design of strided slices](https://github.com/nodemcu/nodemcu-firmware/blob/dev/docs/pixbuf-plus.md) for more details.
---@return pixbuffer|nil @A buffer instance, or `nil`.
function pixbuffer:base() end

---Returns a view of an existing buffer (the "base"). Changes to the base are reflected in the slice and vice versa.\
---Start and stop indices behave the same as for `pixbuf.buffer:sub()`.\
---A step can be specified, to create a view of every Nth element of the base buffer. A step of 2 selects every other element. A step of -1 can be
---used to create a reversed view of a buffer. A step of -2 selects every other element, starting from the opposite end.\
---Operations on a slice address its base buffer's data directly and do not involve the base's methods, so it is just as efficient to use a slice as to
---use the base object. It is possible to create a slice of a slice (... of a slice, etc) with no overhead beyond the allocation of each slice object's
---header userdata.\
---A slice holds a reference to its base so that the lifespan of the buffer to which it points is at least as long as the lifespan of the slice itself.
---The reference can be retrieved using the `:base()` function.\
---See the [design of strided slices](https://github.com/nodemcu/nodemcu-firmware/blob/dev/docs/pixbuf-plus.md) for more details.
---@param start? integer @the first element to include in the slice. If not supplied, it is assumed to be 1. Negative values can be used.
---@param stop? integer @the last element to include in the slice. Negative values can be used. If not supplied, it is assumed to be -1.
---@param step? integer @the distance from one element of the slice to the next. If not supplied, it is assumed to be 1.
---@return pixbuffer buffer0 @A new buffer object that refers to a subset of the same data as the original.
function pixbuffer:slice(start, stop, step) end

---Returns a view of a single channel of the buffer. As with `:slice()`,
---changes to the view are reflected in the buffer and vice versa.\
---Channels can be specified by name or by index. Possible names are 'g', r', 'b' and 'w' and possible indices are 1 to 4.\
---It is an error to refer to a name or index that the buffer does not have.\
---Since a channel view is itself a kind of buffer, it is possible to call `channel()` on it too.\
---In that case names are not permitted and the only valid channel index is 1.\
---See the [design of strided slices](https://github.com/nodemcu/nodemcu-firmware/blob/dev/docs/pixbuf-plus.md) for more details.
---@return pixbuffer buffer0 @A new buffer object that refers to a single channel of the original.
function pixbuffer:channel() end

---Returns the stride (in bytes!) of a buffer.\
---If the buffer object has no base, then it manages its own data and the\
---stride will match its `:channels()`.\
---If the buffer object has a base, then it is a view of another buffer's data.\
---In this case the stride may differ from the number of `:channels()`.
---@return integer @The byte stride of this buffer.
function pixbuffer:stride() end
