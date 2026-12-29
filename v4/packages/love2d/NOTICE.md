# LÖVE 11.5

LuaLS maintains the declarations in this package. Module registrations, type relationships and enumerated values come from [LÖVE 11.5](https://github.com/love2d/love/tree/6eb8d546736d5915a8b5af30b2cf33456dfdcb1a). The signatures and callback annotations were written for LuaLS. The registry keeps the generator and its inputs separately under v4/generators/love2d. This is an independent declaration package. It contains no LÖVE runtime, wiki text or third-party Lua declaration files.

The bindings combine build options. Check which modules the application enables. The graphics.getCanvas signature describes the usual single 2D target. Multiple targets, depth attachments and non-default mip levels can have different return shapes. Some pixel setters accept fewer arguments in the C++ implementation than in the LuaJIT wrapper. Platform and driver support are runtime concerns.

LÖVE is copyright (c) 2006-2023 LOVE Development Team. See the [zlib notice](LICENSE-love.txt). LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry).
