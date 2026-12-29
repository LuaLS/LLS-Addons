# lua-rapidjson

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry).
The API reference is [xpol/lua-rapidjson v0.7.2](https://github.com/xpol/lua-rapidjson/tree/ac827bd5531589e374ab499b58d0ff17e6532e64).
The package contains declarations only. It does not redistribute the implementation, documentation or previous third-party declarations.

The module and its document and schema methods follow the native bindings in src. The JSON null sentinel is distinct from Lua nil. A parse failure reports nil and a message. A schema mismatch reports false and a message. File opening errors can raise at runtime. The types of decoded JSON values and JSON Pointer lookups depend on the input.
