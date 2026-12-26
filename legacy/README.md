# 在 1.19.4、1.20 和 1.20.1 上使用 doom.headreg

**简体中文** · [English](README.en.md)

1.19.4 请下载 [1.19.4 版](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.19.4.zip)。1.20 和 1.20.1 共用 [1.20 至 1.20.1 版](https://github.com/Doom-Flare/doom.headreg/releases/download/v1.1.1/doom.headreg-1.20-1.20.1.zip)。解压后，把 `doom.headreg` 放进世界的 `datapacks` 目录。如果重载后仍未启用，在游戏内执行 `/datapack enable "file/doom.headreg"`。

## 查玩家记录

默认只能自查。输入 `/trigger headreg.qlist set 1` 查看编号。如果显示 8，就输入 `/trigger headreg.query set 8`。服主可以[更改查询范围](../docs/USAGE.md#谁能查到哪些记录)。开放互查后，名单会一次列出所有记录。

管理员查自己用 `/function headreg:api/query`，看名单用 `/function headreg:api/list`。要查 8 号，请在游戏里连续输入这两行。第一行设置的编号由全服共用，其他查询也会改动它。

```mcfunction
/scoreboard players set #qid headreg.calc 8
/function headreg:api/query_id
```

这三个版本没有函数宏，不能直接在 `query_id` 后面加 `{id:8}`。编号从 1 到 1023，清档后原编号仍保留。日期按 UTC 显示，精度为秒。旧版没有按名字查询、翻页或切换时区的功能。

## 为什么一起掉线的两个人会看到不同的结果

假设 Alex 和 Sam 同时断线。Alex 先回来时，Sam 的上一段在线时间尚未结算。等 Sam 回来，数据包才有机会把这两次离开对上。

旧版只参考最近两次结算，先回来的人可能显示 `personal`，后回来的人显示 `global`。旧版的 `exit_peers` 固定为 0，不能用它统计同批离开的人数。1.20.2 及以后的主线版采用[另一种统计方法](../docs/USAGE.md#时间和离线记录怎么算)。

## 维护

`/function headreg:api/audit` 检查执行者自己的档案。`/function headreg:test/run` 包含 13 项自检，请在测试世界运行。数据包格式分别为 12（1.19.4）和 15（1.20、1.20.1）。

维护旧版时请核对 `legacy/data/` 实际内容。已有的构建脚本在仓库的 `.github/tools/` 下，发布用的压缩包会从当前文件生成。
