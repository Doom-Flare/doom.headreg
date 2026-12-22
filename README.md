# doom.headreg · 玩家登录与会话记录

服务器可以用它查一名玩家第一次何时上线、上次在线多久，以及最近十次会话的起止时间。玩家进服时自动登记，普通玩家也可以按编号查询。

[许可条款](LICENSE)


## 安装

从 [v1.0.6 发布页](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.0.6) 下载与服务器版本匹配的文件。使用 **同一发布页** 的 `SHA256SUMS.txt` 校验。主分支的 `dist/` 包含后续改动，即使文件名相同，校验值也可能不同。

解压后把 `doom.headreg/` 放入世界的 `datapacks/`。管理员执行 `/reload` 和 `/function headreg:api/list`。如果列表暂时为空，让测试玩家重新加入后再查。

## 查询记录

先列出玩家编号，再将第二条命令里的 `10` 换成目标编号。两条命令都可以在聊天栏执行。

```mcfunction
/trigger headreg.qlist set 1
/trigger headreg.query set 10
```

玩家离线后，数据包会在下次登记时结算尚未完成的会话。查看最近一次记录时，请把最后一次观察到的游戏刻与实际断线时间区分开。

档案中的 `premium` 表示是否读取到皮肤档案的 `textures` 字段。它无法证明账号所有权，服务器应通过自己的登录认证决定权限。

## 版本支持

| 文件 | Minecraft Java 版 | 数据包格式 |
|---|---|---|
| `dist/doom.headreg-26.3.zip` | 26.3 | 121.0 |
| `dist/doom.headreg-1.21-26.2.zip` | 1.21 · 1.21.1 · 1.21.2 · 1.21.3 · 1.21.4 · 1.21.5 · 1.21.6 · 1.21.7 · 1.21.8 · 1.21.9 · 1.21.10 · 1.21.11 · 26.1 · 26.1.1 · 26.1.2 · 26.2 | 48.0 – 107.1 |
| `dist/doom.headreg-1.20.5-1.20.6.zip` | 1.20.5 · 1.20.6 | 41.0 |
| `dist/doom.headreg-1.20.3-1.20.4.zip` | 1.20.3 · 1.20.4 | 26.0 |
| `dist/doom.headreg-1.20.2.zip` | 1.20.2 | 18.0 |
| `dist/doom.headreg-1.20-1.20.1.zip` | 1.20 · 1.20.1 | 15 |
| `dist/doom.headreg-1.19.4.zip` | 1.19.4 | 12 |

1.19.4、1.20 和 1.20.1 使用旧版实现，只支持按编号查询，时间精确到秒。多语言显示需要另装[资源包](resourcepack/README.md)。安装、管理命令和卸载步骤见[使用说明](docs/USAGE.md)。

## 管理员命令

以下命令由在线管理员在聊天栏执行。查询结果发给执行者。从控制台发起查询时，通过 `execute as <在线玩家> run …` 指定接收者。

| 操作 | 命令 |
|---|---|
| 查询编号 10 | `/function headreg:api/query_id {id:10}` |
| 查看当前时区 | `/function headreg:api/tz` |
| 切换为北京时间 | `/function headreg:api/tz_set {tz:"shanghai"}` |

## 维护与自检

`/function headreg:api/audit` 用于检查主线档案的一致性。完整自检请在测试世界执行 `/function headreg:test/run`。主线测试分段运行，等 `#done headreg.test` 为 1 后再读结果。v1.0.6 主线预期通过 72 项，旧版预期通过 13 项。

[更新记录](CHANGELOG.md) · [旧版实现](legacy/README.md)

## 贡献者

维护者 [Doom_Flare](https://github.com/Doom-Flare)，协作 [DeepSeek](https://github.com/deepseek-ai)。
