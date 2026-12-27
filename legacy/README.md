# 在 1.19.4、1.20 和 1.20.1 上使用 doom.headreg

**简体中文** · [English](README.en.md)

**v1.1.2 正式版**

1.19.4 用 `doom.headreg-1.19.4.zip`，1.20 和 1.20.1 共用 `doom.headreg-1.20-1.20.1.zip`。解压后，把 `doom.headreg` 放进世界的 `datapacks` 目录。如果重载后仍未启用，在游戏内执行 `/datapack enable "file/doom.headreg"`。

> **从旧版（1.19.4 至 1.20.1）切换到主线（1.20.2 及以后）前，请先备份整个世界。** 世界里只保留一份数据包。如果上次升级已经混用了编号，请从那次升级前的备份恢复。

## 查玩家记录

点击「个人档案」查看本次、上次和累计在线时长，以及最近三段有日期的记录。点击「在线记录」可按时间顺序查看最多十段。也可以分别输入 `/trigger headreg.ui set 1` 和 `/trigger headreg.ui set 2`，这两个入口只查自己。

默认只能自查。输入 `/trigger headreg.qlist set 1` 查看编号。如果显示 8，就输入 `/trigger headreg.query set 8`。服主可以[更改查询范围](../docs/USAGE.md#谁能查到哪些记录)。开放互查后，名单会一次列出所有记录。

管理员查自己用 `/function headreg:api/query`，看名单用 `/function headreg:api/list`。要查 8 号，请在游戏里连续输入这两行。第一行设置的编号由全服共用，其他查询也会改动它。

```mcfunction
/scoreboard players set #qid headreg.calc 8
/function headreg:api/query_id
```

这三个版本没有函数宏，不能直接在 `query_id` 后面加 `{id:8}`。编号从 1 到 1023，清档后原编号仍保留。日期按 UTC 显示，精度为秒。旧版没有按名字查询、翻页或切换时区的功能。

## 上次在线时长怎么算

你再次进服时，数据包根据保存的游玩刻数差计算 `prev_play`。离线期间不计时，在线时手动登记会保留本次计时起点。没有有效时间戳时仍能查看时长，但不会写入带日期的历史，也无法比较其他玩家的最后在线时间。旧档缺少起点时，下次成功登记会补上起点，从那时开始计时。

旧版不采集 `leave_game`，因此不填写 `prev_leave` 和 `prev_clean`。旧档里单独的 `prev_clean=1b` 无法说明玩家怎么离开，下次成功登记时会自动清除。

## 为什么一起掉线的两个人会看到不同的结果

假设 Alex 和 Sam 同时断线。Alex 先回来时，Sam 的上一段在线时间尚未结算。等 Sam 回来，数据包才有机会把这两次离开对上。

旧版只查看最近结算的两条记录，跳过自己的记录。找到相差不超过两秒的其他玩家记录时，结果为 `global`。因此 Alex 可能看到 `personal`，Sam 却看到 `global`。恢复旧存档也可能出现匹配。旧版的 `exit_peers` 固定为 0，没有 `exit_seen` 字段，无法统计同批离开的人数。1.20.2 及以后的主线版采用[另一种统计方法](../docs/USAGE.md#时间和离线记录怎么算)。

## 维护

v1.1.2 在 1.19.4 和 1.20.1 隔离服上分别通过了全部 13 项包内自检。1.20 与 1.20.1 共用同一份包，本轮没有单独启动 1.20 服务端。[查看七版回归结果](../docs/USAGE.md#测试范围与构建)

`/function headreg:api/audit` 检查执行者自己的档案。`/function headreg:test/run` 包含 13 项自检，请在测试世界运行。数据包格式分别为 12（1.19.4）和 15（1.20、1.20.1）。

维护旧版时请核对 `legacy/data/` 实际内容。已有的构建脚本在仓库的 `.github/tools/` 下，发布用的压缩包会从当前文件生成。
