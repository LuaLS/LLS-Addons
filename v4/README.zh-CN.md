# LuaLS V4 声明包迁移

2026-12-28。目录基线为 LLS-Addons 的 6f4e7e0。服务端验收版本为 80180b2fd。覆盖 91 包，65 份差异，26 包沿用原件。本目录只包含差异和维护工具，原始声明及其许可由各上游提供。不能叠加到早先的八包补丁上。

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
