# StarfallEx

LuaLS maintains these declarations for the [StarfallEx runtime](https://github.com/thegrb93/StarfallEx/tree/e0113c2c7ed3d557e196f43c292b1701c2f1d8e5/lua/starfall) at `e0113c2c7ed3d557e196f43c292b1701c2f1d8e5`. The offline generator in `v4/generators/starfallex` in LLS-Addons reads the registered API names, types and signatures. See [LICENSE-StarfallEx](LICENSE-StarfallEx) for the upstream terms and [LICENSE.registry](LICENSE.registry) for LuaLS contributions.

The two `von` functions describe StarfallEx's interface to [vON](https://github.com/vercas/vON) by Alexandru-Mihai Maftei (Vercas). See [LICENSE-vON](LICENSE-vON) for the original notice. The implementation is not included.

Use `starfallex` for a chip sandbox. Keep ordinary Garry's Mod addons in a separate project. The sandbox has its own globals, object types and standard library behavior. Client and server APIs are listed together, including permission-dependent functions and optional modules. Availability still depends on the host and realm.

The declarations include the commonly exposed LuaJIT helpers. Completion is not a permissions check. Dynamic ports, runtime-generated classes, custom hooks, socket handles and some host-specific structures have broad types. Enum names and types are provided for tooling. Declaration placeholders are not runtime constants.
