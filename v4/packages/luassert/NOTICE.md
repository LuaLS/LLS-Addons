# luassert for LuaLS V4

LuaLS independently authored these declarations using the [runtime source and tests at v1.9.0](https://github.com/lunarmodules/luassert/tree/8d8dc8a54cc468048a128a867f6449a6c3fdd11a). See [LICENSE](LICENSE) for the upstream copyright and permission notice.

The declarations describe callable assertions, chains, matchers and test doubles. This package contains declarations only. Install the runtime separately.

In LuaLS 4.0.8 a typed assertion accessed as a module field can provide a precise return value while the caller's original variable remains a union. Use the returned value when you need its narrowed type. Assertion names registered at runtime and arbitrary spellings of compound checks cannot be enumerated statically.

LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry). The separate upstream notices above remain applicable.
