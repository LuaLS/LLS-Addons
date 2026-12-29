# CC:Tweaked

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry). The API reference for this package is [CC:Tweaked 1.123.1 for Minecraft 26.4.1](https://github.com/cc-tweaked/CC-Tweaked/tree/d0e1f094584c846165eb144b070f3a90b27fe9c2). We checked the Java bindings, BIOS and ROM libraries for public names, argument formats, file modes and return values. The package contains no upstream runtime code, documentation or third-party declarations.

The Lua 5.2 profile approximates the Cobalt runtime. The package supplies its own io and os definitions. File handles returned by fs.open use dot calls. Streams returned by io.open use colon calls. The type system cannot track closed handles or determine whether a file supports seeking.

Declarations combine normal, advanced, turtle, pocket and command computers. Available peripherals, upgrades, network support, command names and event payloads depend on the server and attached hardware. The device interfaces cover common built-in methods. Custom devices, dynamically generated commands, internal ROM modules and every possible combination of multiple read formats are outside the inventory. HTTP response reads allow both text and binary data.
