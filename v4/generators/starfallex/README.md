# StarfallEx binding generator

Use Python 3.10 or later and a checkout of [StarfallEx](https://github.com/thegrb93/StarfallEx/tree/e0113c2c7ed3d557e196f43c292b1701c2f1d8e5) at `e0113c2c7ed3d557e196f43c292b1701c2f1d8e5`. From this directory run

```sh
python generate.py /path/to/StarfallEx --check
```

Omit `--check` to regenerate the package. Both modes are offline. The generator verifies the normalized digest of the `lua/starfall/libs*/*.lua` inputs. It reads exported names and structured type tags and static enum tables from the sandbox registrations without executing Lua. Only signatures, enum keys and type information are emitted.

When updating, review `contracts.py` for host-specific overrides and `globals_api.py` for the base functions replaced by this sandbox. Keep the independent environment declarations and the StarfallEx and vON notices in the package. Exercise the consumer project on its own, with no Garry's Mod package enabled.
