# Garry's Mod

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry). They describe commonly used GLua interfaces. We checked Lua-side contracts against the [public game scripts](https://github.com/Facepunch/garrysmod/tree/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes), including the constraint, network and table libraries. This package does not ship game code, wiki content or third-party Lua declaration files.

The hook declarations are generated from LuaLS's own signature list. Other declarations are edited directly. The event list covers common hooks and accepts custom event names. It does not inventory every event, panel, realm-specific API or engine constant. Numeric constants describe types only.

The package combines client, server and menu symbols. Script tables such as ENT, SWEP, TOOL and EFFECT are available for editing throughout the project. Their runtime existence depends on the script entry point. Entity validity can change at runtime, including for a non-nil value.
