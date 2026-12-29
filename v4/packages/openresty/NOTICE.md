# OpenResty HTTP APIs

LuaLS independently wrote these type declarations from the documented behavior and implementation of two compatible OpenResty releases.

* [lua-nginx-module v0.10.29](https://github.com/openresty/lua-nginx-module/tree/a1ec138e98801400832fee6030120777bf9bb435) supplies the HTTP API and constants. Copyright Xiaozhe Wang and Yichun Zhang, OpenResty Inc. See [LICENSE](LICENSE) for the upstream BSD terms.
* [lua-resty-core v0.1.32](https://github.com/openresty/lua-resty-core/tree/768ce9631dd91f864ba454af9615a81847c3230c) supplies the LuaJIT implementations of several APIs and ngx.semaphore. Copyright Yichun Zhang, OpenResty Inc. See [LICENSE.lua-resty-core](LICENSE.lua-resty-core) for the upstream BSD terms.

The package describes the HTTP ngx global and ngx.semaphore. It relies on the LuaJIT standard library for coroutine functions and the separate lua-cjson package for JSON. It does not distribute the runtime. Available calls depend on request phase and server configuration.

LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry). The separate upstream notices above remain applicable.
