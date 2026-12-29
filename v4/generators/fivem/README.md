# FiveM native declarations

Download the two archives listed in [LICENSE-natives.txt](../../packages/fivem/LICENSE-natives.txt)
as client.tgz and server.tgz. From this directory run Python 3.9+ offline.

```sh
python generate.py client.tgz server.tgz
python generate.py client.tgz server.tgz --check
```

The generator checks SHA-512, package name, version and ISC metadata.
It reads native signatures only and drops documentation. Handwritten
declarations listed in HANDWRITTEN are maintained outside library/natives.

The CitizenFX [TypeScript generator](https://github.com/citizenfx/fivem/blob/master/ext/natives/codegen_out_dts.lua)
and [Lua generator](https://github.com/citizenfx/fivem/blob/master/ext/natives/codegen_out_lua.lua)
use the same naming rules and emit aliases. Only names present in these
archives are included. Native vectors map to vector3, tuples to Lua multiple
returns, and hash inputs accept strings and Hash. Many handle and numeric
types collapse to number upstream. The generator restores selected handle
names and keeps other numeric types broad.

The library combines client and server APIs. Overloads cover distinct
parameter lists. Identical calls can still have different results by side,
including GetVehicleLockOnTarget and GetEntityScript with one argument.
The two SetPedToRagdoll variants return an optional boolean across sides.
Nullable string overrides follow the null paths in
[PlayerScriptFunctions.cpp](https://github.com/citizenfx/fivem/blob/master/code/components/citizen-server-impl/src/PlayerScriptFunctions.cpp)
and [ResourceScriptFunctions.cpp](https://github.com/citizenfx/fivem/blob/master/code/components/citizen-scripting-core/src/ResourceScriptFunctions.cpp).
