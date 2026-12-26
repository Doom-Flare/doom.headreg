# doom.headreg

**简体中文** · [English](README.en.md)

想知道谁来过服务器，或是自己上次玩了多久？doom.headreg 会在玩家进服时自动登记，最近十段在线记录可以直接在聊天栏里查。适用于 Minecraft Java 版，服务端装一个数据包就够了。

[下载 v1.1.1](https://github.com/Doom-Flare/doom.headreg/releases/tag/v1.1.1) · [服主指南](docs/USAGE.md) · [更新记录](CHANGELOG.md) · [许可](LICENSE)

> **查询权限**
>
> 从 v1.0.6 升级后，普通玩家默认只能查自己。想让大家互相查档，在游戏里执行 `/data modify storage headreg:config access set value "public"`。开启后，其他玩家也能看到档案中的上线记录，主线版还会显示 UUID。[查询权限说明](docs/USAGE.md#谁能查到哪些记录)

## 怎么查自己的记录

进服后输入第一条命令，聊天栏会显示你的编号。如果拿到的是 8，再输入第二条。

```mcfunction
/trigger headreg.qlist set 1
/trigger headreg.query set 8
```

**离开后再进服，上一段在线时间才会结算。** 比如今晚玩了一小时，明天上线后才能查到这一小时。数据包最多保留十段有起止时间的记录。服务器一直读不到有效时间戳时，仍能记下时长，但可能看不到日期和历史明细。

## 给服务器安装

按**服务端版本**选一个文件。下面的链接直接下载数据包。

| Minecraft Java 版 | 下载 |
| --- | --- |
| 26.3 | [doom.headreg-26.3.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-26.3.zip) |
| 1.21 至 26.2 | [doom.headreg-1.21-26.2.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.21-26.2.zip) |
| 1.20.5、1.20.6 | [doom.headreg-1.20.5-1.20.6.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20.5-1.20.6.zip) |
| 1.20.3、1.20.4 | [doom.headreg-1.20.3-1.20.4.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20.3-1.20.4.zip) |
| 1.20.2 | [doom.headreg-1.20.2.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20.2.zip) |
| 1.20、1.20.1 | [doom.headreg-1.20-1.20.1.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20-1.20.1.zip) |
| 1.19.4 | [doom.headreg-1.19.4.zip](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.19.4.zip) |

1. 备份世界。升级时先移走旧包，以免残留旧文件。解压下载的文件，把里面的 `doom.headreg` 文件夹放进世界的 `datapacks` 目录。默认路径是 `world/datapacks/doom.headreg/pack.mcmeta`。
2. 在游戏里以管理员身份执行 `/reload`，再用 `/datapack list enabled` 确认已启用。
3. 让一名玩家重新进服，再由管理员执行 `/function headreg:api/list` 查看名单。

默认显示中文。需要英文、法文或西班牙文提示的玩家，可以单独装[多语言资源包](https://github.com/Doom-Flare/doom.headreg/blob/main/resourcepack/README.md)。

## 服主常用命令

在 1.20.2 及以后的主线版本里，可以按名字查档、翻页和改时区。1.19.4、1.20 和 1.20.1 的命令见[旧版说明](legacy/README.md)。

| 想做什么 | 在游戏里输入 |
| --- | --- |
| 看名单第二页 | `/function headreg:api/list_page {page:2}` |
| 查编号 8 | `/function headreg:api/query_id {id:8}` |
| 查玩家 Alex | `/function headreg:api/query_name {name:"Alex"}` |
| 按北京时间显示 | `/function headreg:api/tz_set {tz:"shanghai"}` |

离线时间相近的记录会计入同一批。仅凭这条记录无法判断当时是否关服、掉线或被踢。档案里的 `premium` 也只说明读到了皮肤纹理字段，不能用来验证账号。

[登记失败怎么办](docs/USAGE.md#进服后没有登记成功) · [时间和离线记录怎么算](docs/USAGE.md#时间和离线记录怎么算) · [测试范围与构建](docs/USAGE.md#测试范围与构建)

## 作者与许可

[Doom_Flare](https://github.com/Doom-Flare) 维护，[DeepSeek](https://github.com/deepseek-ai) 和 [ChatGPT](https://chatgpt.com/) 参与协作。

你可以安装、游玩，按自己的需要修改，也可以分享原版压缩包。发布修改版或商用须事先取得许可，详见 [LICENSE](LICENSE)。
