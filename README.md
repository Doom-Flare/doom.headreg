# doom.headreg

**简体中文** · [English](README.en.md)

想知道谁来过服务器，或是自己上次玩了多久？doom.headreg 会在玩家进服时自动登记，最近二十段在线记录可以直接在聊天栏里查。适用于 Minecraft Java 版，服务端装一个数据包就够了。

**v1.1.3 正式版** · [下载与历史版本](https://github.com/Doom-Flare/doom.headreg/releases) · [服主指南](docs/USAGE.md) · [更新记录](CHANGELOG.md) · [许可](LICENSE)

> **从旧版（1.19.4 至 1.20.1）切换到主线（1.20.2 及以后）前，请先备份整个世界。** 世界里只保留一份数据包。如果上次升级已经混用了编号，请从那次升级前的备份恢复。

> **查询权限**
>
> 从 v1.0.6 升级后，普通玩家默认只能查自己。想让大家互相查档，在游戏里执行 `/data modify storage headreg:config access set value "public"`。开启后，其他玩家也能看到档案中的上线记录，主线版还会显示 UUID。[查询权限说明](docs/USAGE.md#谁能查到哪些记录)

## 怎么查自己的记录

点击「个人档案」查看本次、上次和累计在线时长，以及最近三段有日期的记录。点击「在线记录」可按时间顺序查看最多二十段。也可以分别输入 `/trigger headreg.ui set 1` 和 `/trigger headreg.ui set 2`，这两个入口只查自己。

进服后输入第一条命令，聊天栏会显示你的编号。如果拿到的是 8，再输入第二条。

```mcfunction
/trigger headreg.qlist set 1
/trigger headreg.query set 8
```

**离开后再进服，上一段在线时间才会结算。** 比如今晚玩了一小时，明天上线后才能查到这一小时。数据包最多保留二十段有起止时间的记录。服务器一直读不到有效时间戳时，仍能记下时长，但可能看不到日期和历史明细。

## 给服务器安装

按**服务端的游戏版本**选一行，从一个平台下载即可。七组数据包覆盖 25 个游戏版本，每组各选一版做过回归。[查看测试范围和结果](docs/USAGE.md#测试范围与构建)

| Minecraft Java 版 | GitHub · 解压安装 | Modrinth · 直接放入 ZIP |
| --- | --- | --- |
| 26.3 | `doom.headreg-26.3.zip` | `headreg-1.1.3-26.3.zip` |
| 1.21 至 26.2 | `doom.headreg-1.21-26.2.zip` | `headreg-1.1.3-1.21-26.2.zip` |
| 1.20.5、1.20.6 | `doom.headreg-1.20.5-1.20.6.zip` | `headreg-1.1.3-1.20.5-1.20.6.zip` |
| 1.20.3、1.20.4 | `doom.headreg-1.20.3-1.20.4.zip` | `headreg-1.1.3-1.20.3-1.20.4.zip` |
| 1.20.2 | `doom.headreg-1.20.2.zip` | `headreg-1.1.3-1.20.2.zip` |
| 1.20、1.20.1 | `doom.headreg-1.20-1.20.1.zip` | `headreg-1.1.3-1.20-1.20.1.zip` |
| 1.19.4 | `doom.headreg-1.19.4.zip` | `headreg-1.1.3-1.19.4.zip` |

1. 停服并备份整个世界。升级时先把原有的 `doom.headreg` 文件夹或旧版 ZIP 移出世界的 `datapacks` 目录。
2. **GitHub** 的数据包要解压，把里面的 `doom.headreg` 文件夹放进 `datapacks`。**Modrinth** 的数据包直接把 ZIP 放进去。两种装法选一种。
3. 启动服务器，执行 `/datapack list enabled`。让一名玩家重新进服，再由管理员用 `/function headreg:api/list` 查看名单。[未启用时如何处理](docs/USAGE.md#升级到-v113)

默认显示简体中文。需要多语言提示时，将 GitHub 的 `doom.headreg-lang.zip` 或 Modrinth 的 `headreg-1.1.3-lang.zip` 原样放进客户端 `resourcepacks`，在「选项 → 资源包」里启用其中一份。[多语言资源包说明](https://github.com/Doom-Flare/doom.headreg/blob/main/resourcepack/README.md)

## 服主常用命令

在 1.20.2 及以后的主线版本里，可以按名字查档、翻页和改时区。1.19.4、1.20 和 1.20.1 的命令见[旧版说明](legacy/README.md)。

| 想做什么 | 在游戏里输入 |
| --- | --- |
| 看名单第二页 | `/function headreg:api/list_page {page:2}` |
| 查编号 8 | `/function headreg:api/query_id {id:8}` |
| 查玩家 Alex | `/function headreg:api/query_name {name:"Alex"}` |
| 按北京时间显示 | `/function headreg:api/tz_set {tz:"shanghai"}` |

数据包会比较玩家最后在线的时间。恢复旧存档后，先后离开的玩家也可能显示相同的时间。仅凭这些记录无法判断当时是否关服、掉线或被踢。档案里的 `premium` 只说明读到了皮肤纹理字段，不能用来验证账号。

[登记失败怎么办](docs/USAGE.md#进服后没有登记成功) · [时间和离线记录怎么算](docs/USAGE.md#时间和离线记录怎么算)

主线默认按 UTC 显示。服主用 `/function headreg:api/tz` 查看当前时区。切换到北京时间后，全服的日期按 UTC+8 显示，在线时长不变。旧版固定使用 UTC。

### 筛查没读到皮肤档案的玩家

服主在游戏里输入下面这条命令，可以私下查看哪些在线玩家登记成功，但没读到皮肤纹理。

```mcfunction
/tellraw @s {"selector":"@a[scores={hr.skin=0}]"}
```

`hr.skin=1` 表示读到了纹理，`0` 表示没读到。没有分数的玩家不会列入结果。账号验证由处理登录的服务器或代理完成。

## 特别鸣谢

- 皮革剑 · [GitHub](https://github.com/LeatherSword) · [B 站](https://space.bilibili.com/2127740148)
- 徐木弦 · [GitHub](https://github.com/xu-mu-xian) · [B 站](https://space.bilibili.com/449298404)

## 作者与许可

[Doom_Flare](https://github.com/Doom-Flare) 维护，[DeepSeek](https://github.com/deepseek-ai) 和 [ChatGPT](https://chatgpt.com/) 参与协作。

你可以安装、游玩，按自己的需要修改，也可以分享原版压缩包。发布修改版或商用须事先取得许可，详见 [LICENSE](LICENSE)。
