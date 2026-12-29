# PICO-8

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry). The API reference is the [PICO-8 0.2.7 manual](https://www.lexaloffle.com/dl/docs/pico-8_manual.html) by Lexaloffle Games. The package contains no manual prose, cartridge, emulator, runtime code or third-party declarations.

Use this profile with Lua source files in a PICO-8 project. It uses Lua 5.2 syntax and selects the console APIs, including array writes, iteration, numeric conversion, drawing, input and persistence. LuaLS represents the console's fixed-point values as numbers. The base functions are declared independently so that desktop Lua loaders and host libraries stay out of completions. For additional console APIs see [the table functions](https://pico8wiki.com/index.php?title=APIReference#Tables), [inext](https://pico8wiki.com/index.php?title=INext) and [pack](https://pico8wiki.com/index.php?title=Pack).

The profile enables a subset of the dialect. It does not parse a cartridge container, shorthand conditional statements, print shorthand, glyph identifiers or every PICO-8 operator. Host commands may be restricted in exported cartridges.
