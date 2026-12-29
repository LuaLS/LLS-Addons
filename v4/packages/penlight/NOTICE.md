# Penlight for LuaLS V4

LuaLS maintains this declaration package. The package supplies types only. Install the Penlight runtime separately.

- The [original declarations](https://github.com/goldenstein64/pl-definitions/tree/ef73834d7b54b989a4decf9f4598b83b3c9ef621) by goldenstein64 are under the MIT license in [LICENSE](LICENSE).
- Module documentation and API descriptions draw on [Penlight](https://github.com/lunarmodules/Penlight/tree/e0bc8f7fce3b6a4fdef3660066f5006bf8456b32) by Steve Donovan and David Manura. See [LICENSE-Penlight.md](LICENSE-Penlight.md) for the upstream terms. The reference version used for attribution is 1.15.0.
- The [comprehension module](https://github.com/lunarmodules/Penlight/blob/e0bc8f7fce3b6a4fdef3660066f5006bf8456b32/lua/pl/comprehension.lua) credits David Manura, copyright 2008, under the MIT license.
- The [XML module](https://github.com/lunarmodules/Penlight/blob/e0bc8f7fce3b6a4fdef3660066f5006bf8456b32/lua/pl/xml.lua) also credits Matthew Wild and Waqas Hussain, copyright 2008–2010, for work derived from Prosody. Their notices remain in the declarations.

LuaLS adapted the configuration and declarations for V4, including generic collection types, table writes and filesystem signatures. The package uses the LuaLS-maintained LuaFileSystem declarations. The optional `globals` feature enables the 36 module globals separately.

LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry). The separate upstream notices above remain applicable.
