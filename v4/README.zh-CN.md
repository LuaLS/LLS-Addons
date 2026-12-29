# LuaLS V4 声明包迁移

2026-12-28。目录基线为 LLS-Addons 的 6f4e7e0。首轮服务端验收版本为 `80180b2fd`，FiveM 单独在 `48fd618c6` 上复验。覆盖 91 包，65 份差异，26 包沿用原件。本目录只包含差异和维护工具，原始声明及其许可由各上游提供。不能叠加到早先的八包补丁上。

首轮验收后，FiveM 补丁追加了可选字段、下标、方法和调用语法，需要支持 `Lua.runtime.optionalChainMode` 的服务端。`falsy` 模式在遇到 `false` 时短路并保留原值。补丁还通过 `in` 启用同名字段解包。复验覆盖短路、普通索引诊断、解包结果、补全、跳转以及从 `Citizen` 解包的两个线程函数的签名。

FiveM 补丁还为各层目录下的 `fxmanifest.lua` 和 `__resource.lua` 提供独立的 `FiveM.ManifestEnv`。旧版 Addon Manager 不会自动应用 V4 补丁。手动启用时，把补丁输出的 FiveM `library` 目录加入 `workspace.library`，再把输出目录 `config.json` 的 `settings` 中这两条规则复制到项目 `.luarc.json` 的顶层。普通脚本仍使用原来的环境。

```json
{
  "[**/fxmanifest.lua]": { "runtime.environment": "FiveM.ManifestEnv" },
  "[**/__resource.lua]": { "runtime.environment": "FiveM.ManifestEnv" }
}
```

常用字段见 [FiveM 清单文档](https://docs.fivem.net/docs/scripting-reference/resource-manifest/)。自定义名可接受字符串或字符串数组，还可以接一张附加表。补全只列出具名字段。使用方回放覆盖两种清单和普通客户端脚本。

## NodeMCU 模块

按设备选择一个固件包。以下模块需要在设备上另行安装或编译，声明包只提供类型信息。

- [ESP8266](https://github.com/nodemcu/nodemcu-firmware/tree/c8faff28e7e1676c7d14ece13e2cbb293860337e/lua_modules) 覆盖旧插件的全部 22 个名称，包括 21 个 Lua 模块和原生 [ads1115](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/modules/ads1115.c)。`bme280` 的 Lua 模块和原生全局库分别提供签名。从 `node.LFS` 加载 FTP 或 Telnet 时，先检查对应加载函数是否存在。
- [ESP32](https://github.com/nodemcu/nodemcu-firmware/tree/69cdca306002c1ea413badf08c22c07bb534bd35/lua_modules) 的 20 条旧映射中，有 8 个同名模块，分别为 `bh1750`、`ds18b20`、`ds3231`、`HDC1000`、`imap`、`lm92`、`mcp23008` 和 `yeelink_lib`。其中 `ds18b20` 使用 `readTemp`，ESP8266 使用 `read_temp`。该分支另有 `http.lua` 和 Telnet 示例。其余 12 个名称见 [verification.json](verification.json)。

请通过 `require` 的返回值使用模块表和构造函数。旧插件用来改写文本的 `FIFO`、`lc_meta` 等全局名已移除。[IMAP](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/lua_modules/email/imap.lua) 会设置全局表 `imap`，[加载器](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/lua53/loadlib.c) 返回 `true`。使用方回放在两个独立项目中覆盖全部 30 次模块加载。

### 显示屏驱动

请直接使用 `u8g2` 或 `ucg` 上的型号名。旧插件的占位函数 `u8g2DisplayTypeI2C`、`u8g2DisplayTypeSPI` 和 `ucgDisplayType` 已移除。声明覆盖全部可选型号，设备上实际可用的型号由固件编译选项决定。

- ESP8266 提供 [123 个 U8G2 构造函数](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/include/u8g2_displays.h) 和 [10 个 UCG 构造函数](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/include/ucg_config.h)，SPI 总线参数传整数编号。
- ESP32 提供 [122 个 U8G2 构造函数](https://github.com/nodemcu/nodemcu-firmware/blob/69cdca306002c1ea413badf08c22c07bb534bd35/components/u8g2/Kconfig.u8g2) 和 [10 个 UCG 构造函数](https://github.com/nodemcu/nodemcu-firmware/blob/69cdca306002c1ea413badf08c22c07bb534bd35/components/ucg/Kconfig.ucg)，SPI 总线参数传 `spi.master` 返回的对象。[UCG 构建脚本](https://github.com/nodemcu/nodemcu-firmware/blob/69cdca306002c1ea413badf08c22c07bb534bd35/tools/ucg_config.pl) 导出的三个名称为 `seps225_16x128x128_univision_hw_spi`、`ssd1331_18x96x64_univision_hw_spi` 和 `ssd1351_18x128x128_ilsoft_hw_spi`。这两版固件中，只有 ESP8266 提供 `sh1122_i2c_256x64`。

U8G2 也支持只传帧缓冲回调。每帧开始时回调收到 `nil`，随后每行收到一个游程编码的字符串。

## Penlight

挂载声明后，LuaLS 在整个项目中提供 [Penlight 加载器](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/import_into.lua) 支持的 36 个全局名，不检查程序是否已加载[全局入口](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/init.lua)。运行时若要直接使用这些名字，应先在同一 Lua 环境加载一次 `pl`。

只需局部访问时，可以直接加载子模块，也可以创建独立环境。下面两种写法都不需要先把整套模块导入全局。

```lua
local List = require 'pl.List'
local items = List():append(1)
```

```lua
local pl = require 'pl.import_into'()
local count = pl.tablex.size({})
```

传入已有表时，加载器保留原字段，单独写入 `utils`。使用返回的环境表即可获得模块补全。传入 `true` 时，第二个返回值是单独记录新增赋值的表。

映射和日期的构造函数会返回各自的具体类型，包括 `MultiMap`、`OrderedMap`、`Date.Interval` 和 `Date.Format`。[Penlight 的集合](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/Set.lua)关闭了实例方法查找，让元素能与操作同名。请通过模块调用集合函数。

```lua
local Set = require 'pl.Set'
local values = Set({'len', 'map'})
local count = Set.len(values)
```

[tablex.new](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L782-L809) 接受固定值或生成函数。LuaLS 将生成函数的下标推断为整数，将其返回类型作为数组元素类型。两个范围函数在参数均为整数时返回 `pl.List<integer>`，使用小数步长时返回 `pl.List<number>`。

[tablex.sub](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L757-L781)、[List.slice 和 List.chop](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L221-L273) 可省略起止下标。调用 `tablex.clear` 或 `tablex.removevalues` 后，读取自动推断的局部数组时，结果可能包含 `nil`。LuaLS 不精确追踪被删除的位置。向 `tablex.removevalues` 传入 `pl.List`，返回值仍可调用列表方法。

[列表](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L49-L87)在复制、切片和过滤后保留元素类型。空列表和省略类型参数的 `pl.List` 默认使用 `pl.List<any>`。要检查空列表的后续写入，请显式标注元素类型。

```lua
local List = require 'pl.List'
local ids = List{1, 2, 3}:slice(-2)
local labels = ids:map(function(id) return tostring(id) end)
```

这里的 `ids` 是 `pl.List<integer>`，`labels` 是 `pl.List<string>`。`List.map` 和 `tablex.imap` 的回调返回 `nil` 时，[映射结果](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L326-L333)会存入 `false`。不同元素类型的列表拼接后得到 `pl.List<any>`。用 [transform](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L406-L413) 原地改变元素类型时，请使用返回值获取新类型。已有引用保留原来的静态类型。

[映射](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/Map.lua#L39-L102)在复制、迭代以及通过 `keys`、`values` 和 `items` 获取列表时保留键值类型。缺键时读取结果可能为 `nil`。给 `set` 传入 `nil` 可以删除键。空映射和省略类型参数的 `pl.Map` 默认使用 `pl.Map<any, any>`。要检查空映射的后续写入，请显式标注键值类型。

```lua
local Map = require 'pl.Map'
local scores = Map{alice = 1}
local copy = Map(scores)
local value = copy:get('bob')
```

这里的 `copy` 是 `pl.Map<string, integer>`，`value` 是 `integer | nil`。要从映射实参推断键值类型，需使用包含 `fee6d1828` 类索引修复的 LuaLS。

[MultiMap](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/MultiMap.lua#L17-L50) 的类型为 `pl.MultiMap<K, V>`，每个键对应一个 `pl.List<V>`。传入普通表时，每个值是一个列表。传入 `Map` 或其派生实例时，每个值整体作为一个元素加入列表，因此传入已有的多值映射会再嵌套一层。[List.partition](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L475-L486) 保留原列表的元素类型，回调返回 `nil` 时使用字符串 `"<nil>"` 分组。

```lua
local MultiMap = require 'pl.MultiMap'
local groups = MultiMap{red = {1, 2}, blue = {3}}
local group = groups:get('red')
local nested = MultiMap(groups)
```

这里的 `group` 是 `pl.List<integer> | nil`，`nested` 是 `pl.MultiMap<string, pl.List<integer>>`。

[OrderedMap](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/OrderedMap.lua#L23-L62) 可接收字典或由单键表组成的数组。读取键、值和迭代时保留相应的类型参数。要从嵌套表构造式推断类型，需使用包含 `beb367ce6` 修复的 LuaLS。

[Set](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/Set.lua#L39-L70) 从列表取元素，从 `Map` 或其他集合取键。请通过模块调用 `Set.values`、`Set.map` 等函数。按元素查询集合时，结果为 `true` 或 `nil`。空容器缺少的类型参数默认为 `any`。

从显式数组构造集合时，`Set` 保留元素类型并排除 `nil`。没有元素类型的空表仍得到 `pl.Set<any>`。把 `OrderedMap` 的构造调用直接传给 `OrderedMap` 或 `MultiMap` 时，需要包含 `2af784b98` 修复的 LuaLS 才能保留键值类型。

从 LuaLS `2d645f11a` 起，`MultiMap:update` 对普通表检查每个键对应的值列表，对 `Map` 检查每个键对应的单个值。`OrderedMap:update` 按接收者的类型检查普通字典、单键表数组和已标注的映射。

## LuaLogging

LuaLS 会在 `logging` 模块上补全全部 8 个[日志输出模块](https://github.com/lunarmodules/lualogging/tree/828c906a97ef6157bbd377ef97e8a5b52bbe63a1/src/logging)。运行时要先加载对应子模块，才能使用同名字段。也可以直接调用子模块或它的 `new` 函数。三种写法都能创建日志对象。

```lua
local logging = require 'logging'
require 'logging.console'
local logger = logging.console({})
logger:info('ok')
```

## Garry’s Mod

在末尾追加和指定位置插入时，`table.insert` 都会返回插入下标。声明用 `@writes` 推断初始空表的元素类型，需要 LuaLS V4 服务端提交 `304ae6667` 或后续版本。

## 五包的标准库同名函数

这五份补丁使用方括号形式的 `@reads`，需要 LuaLS V4 服务端 `985364a9b` 或后续版本。请从锁定原件重新应用。各包的运行时和内置库开关保持不变。

| 包 | 核对路径 | 迁移处理 |
| --- | ---: | --- |
| Garry’s Mod | 139 | 109 个路径直接使用内置声明。保留[插入下标](https://wiki.facepunch.com/gmod/table.insert)、[调试扩展](https://wiki.facepunch.com/gmod/debug.getinfo)、宿主类型名、`DateData`、全局 `jit.util` 和禁用接口的提示。 |
| [PICO-8](https://www.lexaloffle.com/dl/docs/pico-8_manual.html) | 15 | 合并绘图用的 `print` 重载，保留载入卡带的 `load`。为已有的迭代、原始读写、选择和解包函数补充类型。 |
| [Picotron](https://www.lexaloffle.com/dl/docs/picotron_manual.html) | 10 | 合并绘图重载，补充已有的表操作。保留自己的 API 范围。 |
| [StarfallEx](https://github.com/thegrb93/StarfallEx/tree/e0113c2c7ed3d557e196f43c292b1701c2f1d8e5/lua/starfall/libs_sh) | 93 | 保留沙盒的文件接口、调试信息限制、协程恢复方式和插入下标。`rawset` 只声明写入。`xpcall` 的错误处理函数还接收回溯字符串。 |
| [TTSLua](https://api.tabletopsimulator.com/base/) | 38 | 合并颜色转换入口，复用已有的 `unpack` 别名，保留 MoonSharp 的日期类型和字符串扩展。 |

[核对清单](stdlib.json)按包记录复用内置声明、调整签名、保留宿主声明和合并重复项的路径。一条路径可以同时有合并和调整，统计时按包去重。包括两个文件接口的同名对照。其余四包禁用了基础库，在声明包内维护所需的接口。

`check.py` 在每个项目里检查签名、悬浮和定义，并用独立调用检查实际类型。五包原先有 26 条路径无法取得签名，迁移后 295 条均可查询。435 个 Lua 文件分别按包诊断，未运行游戏、固件或旧插件。

### 致谢

部分签名改编自 [LuaLS 标准库模板](https://github.com/LuaLS/lua-language-server/tree/985364a9b897d18be66b17a95663884fd4b1d00d/meta/template)。分发这些改编时请保留 [LuaLS 的 MIT 许可](LuaLS-LICENSE.md)及各原包的许可。

## PICO-8 和 Picotron 的数组函数

[PICO-8](https://www.lexaloffle.com/dl/docs/pico-8_manual.html#ADD) 和 [Picotron](https://www.lexaloffle.com/dl/docs/picotron_manual.html#add) 都支持在尾部追加或在指定位置插入。局部数组以空表初始化时，LuaLS 根据传给 `add` 的值推断元素类型。`all` 循环和 `foreach` 回调保留该类型。`del`、`deli` 和接收数组的 `rnd` 返回元素时保留其类型，也考虑没有元素的情况。`count` 可以省略要统计的值。

[PICO-8 的使用示例](https://www.lexaloffle.com/bbs/?pid=125142)还展示了 `add` 返回插入值的用法。Picotron 保持未声明返回类型。

## 批量写入数组

需要 LuaLS V4 服务端提交 `5aa55644c` 或后续版本。来源没有可写元素时，`tablex.insertvalues`、`tablex.move`、`table.append`、`table.prepend` 和 `table.Add` 保留目标表原来的类型，返回表也保持一致。声明不精确追踪长度、插入位置和覆盖范围。Penlight 的 `icopy` 在来源为空时仍可能清除尾部。

- [Penlight](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L708-L843) 的 `tablex.insertvalues` 可以指定位置，也可以省略位置直接追加。`icopy` 清除复制范围后的尾部，`move` 保留尾部。`set` 可以接收固定值，或用整数下标调用生成函数并写入返回值。
- [LuaTeX lualibs](https://github.com/latex3/lualibs/blob/a86c5cdf063692ff7d31da439bddd88c1a3ec0c9/lualibs-table.lua#L305-L325) 的 `table.append` 和 `table.prepend` 复制来源的顺序项。
- [Garry’s Mod](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/table.lua#L113-L126) 的 `table.Add` 遍历 `pairs`，具名键对应的值也会成为数组元素。

## 内容

- `manifest.json` 按原盘点编号列出仓库、提交、依赖、逐文件变动和 SHA-256。包校验范围是 `config.json` 与 `library/` 下全部 Lua 文件的原始字节，使用按路径排序的 SHA-256 清单。许可和 README 不计入哈希。
- `verification.json` 记录独立诊断、LSP 使用方请求、X4 的 1,938 个函数、四种加载入口和部分类型正反例。所有结果只适用于所列版本。
- `apply.py` 使用 Python 3.11 或更新版本和 Git，从已准备的原件离线创建新目录。不会改写源目录、执行插件、下载软件或修改 VS Code 设置。
- `check.py` 在已构建的 LuaLS V4 服务端根目录执行，校验输出哈希、各包抽样的候选、悬浮、签名和包内定义，并单独验证 X4 每个 FFI 函数的签名与跳转。返回 0 表示通过。完整的项目诊断数据另见验收文件。

## 使用

也可把已检出的目录仓 addons 作为来源，工具能识别包名下的 module 子目录。两个特殊来源见下文。使用独立副本时，把各仓库锁定提交中的原件放到 `pinned/<包名>/`。每个目录应包含原始 `config.json` 和 `library/`，保留仓库根目录的许可证、README 及原始换行。脚本接受一个或多个包名，省略包名则处理全部包。选择单包会自动带上清单中的直接依赖。使用不存在的输出目录。

```powershell
python apply.py D:\work\pinned D:\work\addons LuaPlayerYT
```

在已构建的服务端根目录回放所选包。只传入可信的构建和本地文件。

```powershell
python D:\work\migration\check.py D:\work\addons LuaPlayerYT
```

本机已经准备好完整目录时，可直接按需挂载各包的 `library` 子目录。使用方应按实际环境合并包配置和依赖。不要把同一库的多个版本、不同游戏的全局环境或全部 91 个包一次性挂入同一个项目。检查脚本按包启动独立进程，不安装运行时库。

## 来源与兼容性

- lapis 保持原锁定提交，文件从 [Software Heritage](https://archive.softwareheritage.org/api/1/revision/1b14281a16c0f9ca4b7d55ba6a24ad56d4bfc7e4/) 恢复。根目录标识见清单的 directory。
- LuaPlayerYT 原提交无法恢复。使用 [LuaPlayerYTDocs 的 0.5_beta_4](https://github.com/antim0118/LuaPlayerYTDocs/tree/a694120c4aede342fda4691ce5d3d04101a91a81/public/LLS/0.5_beta_4)。在 `pinned/LuaPlayerYT/` 下保留原仓路径 `public/LLS/0.5_beta_4/`，或把其中的 11 个文件放入 `library/`。配置由补丁新增，按 Lua 5.1 验收。旧来源保存在 previous，未证明版本等价。六个具名 userdata 句柄现在分开检查。
- LuaSTG 采用声明的公开模块名，Luvit 保留默认路径。LuaMetaTeX 自带局部方向别名。独立使用时不再附加与其接口重名的 LuaTeX。检查依赖与运行时配置时使用各包自己的 config.json。
- [LuaJIT FFI](https://luajit.org/ext_ffi_semantics.html) 的标量、指针和字符串转换以及 [CC 补全构造器](https://tweaked.cc/library/cc.shell.completion.html#v:build) 的回调遵循各自的类型约定。饥荒中只提供名字的 657 个组件和 Umbrella 稳定版的 263 个外部类仍缺详细成员。宿主、生成器、旧插件、发布许可与所有 API 的行为尚需分项目确认。
