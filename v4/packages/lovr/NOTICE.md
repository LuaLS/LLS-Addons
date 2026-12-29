# LÖVR

LuaLS maintains these declarations for [LÖVR v0.19.1](https://github.com/bjornbytes/lovr/tree/4cf53619225a20ae8007ecf5f5528e624887e82d) at `4cf53619225a20ae8007ecf5f5528e624887e82d`. The generator in `v4/generators/lovr` in LLS-Addons cross-checks the runtime's C bindings and math exports with API facts from [the corresponding 0.19 documentation tree](https://github.com/bjornbytes/lovr-docs/tree/977c1e8076be17715e07238a3afe744cc2b898c4/api/lovr) at `977c1e8076be17715e07238a3afe744cc2b898c4`. It reads static data and does not ship upstream documentation, examples or runtime implementations. See [LICENSE-LOVR](LICENSE-LOVR) and [LICENSE.registry](LICENSE.registry).

The package includes engine callbacks, numeric and object overloads, option records, and correlated file and physics query results. Use `vector` and `quaternion` for the 0.19 math APIs. The `globals` feature follows the default in [boot.lua](https://github.com/bjornbytes/lovr/blob/4cf53619225a20ae8007ecf5f5528e624887e82d/etc/boot.lua) and adds the compatibility names `vec2`, `vec3`, `vec4`, `quat`, `mat4` and their capitalized forms. Set the feature to `false` when the game disables `t.math.globals`.

The `lovr` class supplies parameter types for callback definitions. In `lovr.conf` the host supplies an initial window table. You can edit its fields directly or assign `nil` or `false` to disable the window. The read type describes the initial table. LuaLS 4.0.8 does not track a later read after disabling the window.

External networking modules and runtime-specific availability of individual graphics and headset features are outside this snapshot. Some data buffers, vertex layouts and callback payloads have broad table types.
