# Xmake

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry). They describe the Lua interfaces of [Xmake v3.1.3](https://github.com/xmake-io/xmake/tree/e844abc404293aeb0b5d16ef81c5c224ade35333/xmake), pinned to commit e844abc404293aeb0b5d16ef81c5c224ade35333. API names and behavior were checked against the official project interpreter, package and tool implementations, and sandbox modules. No Xmake source code, upstream documentation or third-party declaration files are distributed here.

The library covers common project definitions and build scripts. Scope-specific functions are visible together for editing. Xmake chooses callback objects according to the active scope, and named imports may depend on local modules or plugins. Some platform, language, toolchain and extension APIs may be unavailable in a particular build. Additional options and dynamically generated keys use broad types. The declarations do not execute build scripts or install dependencies.

Callback signatures accept both script names and inline functions. For multiple patterns the declaration checks the argument types but does not enforce the exact order of every pattern and options table. Supply an explicit parameter type for hooks such as on_load that can apply to several different object types.
