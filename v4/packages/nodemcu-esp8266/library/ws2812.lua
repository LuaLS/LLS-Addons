---@meta

--=== ws2812 ===

---@class ws2812
---@field MODE_SINGLE integer
---@field MODE_DUAL integer
---@field SHIFT_LOGICAL integer
---@field SHIFT_CIRCULAR integer
ws2812 = {}

---Initialize UART1 and GPIO2, should be called once and before write().
---Initialize UART0 (TXD0) too if `ws2812.MODE_DUAL` is set.\
---In `ws2812.MODE_DUAL` mode you will be able to handle two strips in parallel but will lose access to Lua's serial console as it shares the same UART and PIN.
---@param mode? integer @(optional) either `ws2812.MODE_SINGLE` (default if omitted) or `ws2812.MODE_DUAL`
---|>`ws2812.MODE_SINGLE`
---|`ws2812.MODE_DUAL`
---@return nil
function ws2812.init(mode) end

---Send data to one or two led strip using its native format, which is generally\
---Green, Red, Blue for RGB strips and Green, Red, Blue, White for RGBW strips.
---@param data1 string|pixbuffer|nil @payload to be sent to one or more WS2812 like leds through GPIO2
---@param data2? string|pixbuffer|nil @"(optional) payload to be sent to one or more WS2812 like leds  \n through TXD0 (`ws2812.MODE_DUAL mode` required)"
---Payload type could be:
--- - `nil` nothing is done
--- - `string` representing bytes to send
--- - a `pixbuf` object containing the bytes to send. The pixbuf's type is not checked!\
---The pixbuf may be a slice and it may be strided (see the [design of strided slices](https://github.com/nodemcu/nodemcu-firmware/blob/dev/docs/pixbuf-plus.md)).
---@return nil
function ws2812.write(data1, data2) end

---@deprecated
---For backwards-compatibility, `pixbuf.newBuffer()` is aliased as `ws2812.newBuffer()`,\
---but this will be removed in the next nodemcu-firmware release.
---
---Allocate a new memory buffer to store led values.
---@param numberOfLeds integer @length of the led strip
---@param bytesPerLed integer @3 for RGB strips and 4 for RGBW strips
---@return pixbuffer
---@nodiscard
function ws2812.newBuffer(numberOfLeds, bytesPerLed) end
