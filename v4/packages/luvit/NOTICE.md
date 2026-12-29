# Luvit for LuaLS V4

LuaLS independently authored these type declarations from the public interfaces and behavior of [Luvit 2.18.1](https://github.com/luvit/luvit/tree/8e5a6aca15b1e5bec2398a4dadc622aea4ead7ec) at commit `8e5a6aca15b1e5bec2398a4dadc622aea4ead7ec`. The upstream [license](https://github.com/luvit/luvit/blob/8e5a6aca15b1e5bec2398a4dadc622aea4ead7ec/LICENSE.txt) applies to the runtime. This package contains declarations only. It includes no Luvit implementation, documentation, or third-party declaration files. LuaLS maintains the declarations under the [registry MIT license](LICENSE.registry).

Install Luvit separately. This package targets its LuaJIT environment. The [startup code](https://github.com/luvit/luvit/blob/8e5a6aca15b1e5bec2398a4dadc622aea4ead7ec/init.lua) sets the global `process` object. The `process` module exports a factory. Use `require('stream')` for the stream classes.

The [file system implementation](https://github.com/luvit/luvit/blob/8e5a6aca15b1e5bec2398a4dadc622aea4ead7ec/deps/fs.lua#L464-L487) returns `false` when opening a file fails in `readFileSync`. A later failure can return `nil`. Check the first result for truthiness before using it as a string.

The declarations cover the top-level Lua modules in the pinned release. They leave native dependencies such as libuv, OpenSSL and LuaJIT FFI to separate libraries. Dynamic event payloads, platform-specific options, user-defined stream chunks and coroutine error paths have broad types. Static types cannot describe all metatable changes, module loader behavior or side effects of optional runtime extensions.
