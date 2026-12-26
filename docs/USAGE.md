# doom.headreg 服主指南

**简体中文** · [English](USAGE.en.md)

[下载和安装](../README.md#给服务器安装) · [查询权限](#谁能查到哪些记录) · [查档和翻页](#查档和翻页) · [登记失败](#进服后没有登记成功) · [时区](#改成北京时间) · [卸载](#清档和卸载)

以下带 `/` 的命令都在游戏聊天栏里输入。玩家能直接用 `/trigger`，管理命令需要相应权限。文中的 Alex 和编号 8 都是例子。

## 从 v1.0.6 升级

备份世界，停服后把旧的 `doom.headreg` 文件夹移出 `datapacks`，再放入解压出的新文件夹。世界目录取决于 `server.properties` 里的 `level-name`。不要把两个版本放在一起。

启动后执行 `/datapack list enabled`。如果包只出现在 `/datapack list available` 里，可以执行 `/datapack enable "file/doom.headreg"`。如果两边都找不到，检查 `pack.mcmeta` 是否就在 `datapacks/doom.headreg/` 下。

升级保留原编号和档案。从升级后的第一次结算开始，数据包会逐次记下离线刻。升级前已丢失的记录无法找回。无需清档，也不用给每个人手动登记。

## 谁能查到哪些记录

没有设置过查询范围的世界默认只允许自查，旧世界升级后也一样。在游戏中执行 `/data get storage headreg:config access` 可以看当前设置。按需要选一行执行，设置会保留到下次启动。

| 想开放的范围 | 管理命令 |
| --- | --- |
| 玩家只能查自己 | `/data modify storage headreg:config access set value "self"` |
| 玩家可以互查 | `/data modify storage headreg:config access set value "public"` |
| 关闭玩家自助查询 | `/data modify storage headreg:config access set value "admin"` |

`public` 会公开名单和按编号查询的档案，包括登记次数、上次在线时长和已有的历史记录。主线版还会显示 UUID。想让大家只看自己的记录，选 `self` 即可。填错模式名也按 `self` 处理。

这里限制的是两条 `/trigger` 命令。即使设为 `admin`，自动登记仍会继续，管理员仍能用 `/function` 查档。

## 查档和翻页

玩家先输入 `/trigger headreg.qlist set 1`。自查模式会告诉你自己的编号，公开模式会列出名单。假设要查 8 号，就输入 `/trigger headreg.query set 8`。编号从 1 开始。收到“没有权限”时，不能据此判断对方有没有档案。

**主线版从 1.20.2 开始。** 公开模式下，把 `/trigger headreg.qlist set 1` 末尾的 `1` 换成 `2` 就能翻页。标题中的 `1 / 3` 表示共三页，当前显示第一页。每页最多检查 20 个编号。清档留下的位置会跳过，后一页的记录不会提前补进来，所以一页可能不足 20 人，甚至只剩标题。输入超出范围的正页码会提示有效范围。

| 管理员要查什么 | 主线命令 |
| --- | --- |
| 第一页、第二页 | `/function headreg:api/list`、`/function headreg:api/list_page {page:2}` |
| 自己的档案 | `/function headreg:api/query` |
| 8 号的档案 | `/function headreg:api/query_id {id:8}` |
| Alex 的档案 | `/function headreg:api/query_name {name:"Alex"}` |
| 检查自己的档案是否一致 | `/function headreg:api/audit` |

结果发给执行命令的玩家。在服务端控制台输入下面这行，在线的 Alex 会看到 8 号的档案。请把 Alex 换成有权查看记录的接收者。

```text
execute as Alex run function headreg:api/query_id {id:8}
```

**1.19.4、1.20 和 1.20.1** 会一次显示完整名单。管理员按编号查询时要分两步，在游戏里连续输入下面两行。第一行设置的是共用查询编号，期间有其他查询时可能被改写。

```mcfunction
/scoreboard players set #qid headreg.calc 8
/function headreg:api/query_id
```

这三个版本没有按名字查询、分页和切换时区的命令。玩家仍可使用上面的两条 `/trigger`。

## 进服后没有登记成功

读取玩家头颅失败时，数据包会在玩家在线期间每隔 20 个游戏刻重试一次，最多再试五次。Alex 登记失败不会占用其他人的重试次数。

```mcfunction
/scoreboard players get Alex hr.tries
```

成功后计数归零。读到 6 说明首轮和五次重试都已失败。这时先确认主世界的中转区块仍在加载，带有 `headreg.display` 标签的物品展示实体还在。下面两条命令只做检查。

```mcfunction
/execute in minecraft:overworld run forceload query 1184704 1184704
/execute in minecraft:overworld if entity @e[type=minecraft:item_display,tag=headreg.display,limit=1]
```

修复后，让 Alex 重新进服，或在他在线时执行 `/execute as Alex run function headreg:api/register`。查档用 `query` 即可。每次成功调用 `register` 都会增加登记次数，即使玩家没有重新登录。

## 时间和离线记录怎么算

**时长和日期来自两处。** 上次在线时长取自游戏内的游玩时间统计，`prev_play` 的单位是游戏刻，按每 20 刻折算一秒。主线版在下次进服时先记下结算需要的数值。哪怕登记要重试，等待的时间也不会算到上一次。

日期需要从玩家皮肤档案中取得有效时间戳。档案可能来自缓存，显示的档案时间与实际进服时间会有差别。服务器用游戏刻推算之后的时间，停服期间计时会暂停，后续读到较新的有效时间戳才能向前校正。一直没有可用时间戳的世界可以记录时长，但不会凭空补出带日期的历史。

**两个“十次”分别回答不同的问题。**

- `history` 最多保留十段有起止时间的会话。玩家查档时看到的是这组记录。
- 主线的 `last_exit_tick` 和 `older_exit_ticks` 合计保留最近十次结算的离线刻。它们用于判断同一批离开的玩家，即使没有可用的日历时间也能比较。

例如，Alex 和 Sam 一起掉线，Alex 先回来，之后又断线几次。只要最初的那次离线刻还在，Sam 回来时仍能找到 Alex。等 Alex 第十一次结算后，最早那次已经被挤出记录，Sam 可能就找不到这位同伴了。

主线按最后观察到的游戏刻比较，前后相差不超过两刻就算相近。`exit_seen` 统计扫描到的其他有名字的档案条目，`exit_peers` 统计其中命中的条目。重复编号会影响计数，两者都不能当作当时的在线人数。

| `exit_kind` | 这次结算能看出什么 |
| --- | --- |
| `global` | 至少找到一条离开时间相近的其他记录 |
| `personal` | 有其他记录可供比较，未找到时间相近的记录 |
| `solo` | 没有其他记录可供比较 |

只凭这些值无法区分关服、主动退出、被踢和网络中断。旧版只参考最近结算的两条记录，结果还会受重连顺序影响。

**关于皮肤信息**　查档时，皮肤纹理标记 `premium` 为 1 表示档案里有 `textures` 字段，0 表示没有读到该字段。数据包不核验签名，不能凭它判定账号所有权或授予权限。

## 改成北京时间

主线默认使用 UTC。第一条命令查看当前时区，第二条切换为北京时间，所有玩家共用这个设置。

```mcfunction
/function headreg:api/tz
/function headreg:api/tz_set {tz:"shanghai"}
```

内置时区有 `utc`、`shanghai`、`tokyo`、`kolkata`、`nepal`、`london`、`paris`、`new_york`、`los_angeles` 和 `sydney`。后五个按各自规则处理夏令时。切换后，旧档案每刻更新一条，人数多时要等一会儿。

## 清档和卸载

`/function headreg:api/clear` 只清除执行者自己的档案，保留编号。清档前先备份世界。再次登记会从新记录开始，原编号可以重新出现在名单里，位置可能改变。

只想停用时，停服后把 `doom.headreg` 文件夹移出 `datapacks` 再启动。原有档案、计分板、展示实体和强加载设置可能仍留在世界里。先确认是否还要恢复使用，以及其他数据包是否共用该区块，再决定是否清理。

## 测试范围与构建

v1.1.0 的主线逻辑在 Java 版 1.20.2、1.20.4、1.20.5、1.21.6 和 26.3 的隔离服上做过回归。五个版本各通过 72 项包内自检。1.20.4 和 1.20.5 分别检查了旧式头颅 NBT 和物品组件，使用离线测试账号，纹理时间戳另用构造样本验证。

v1.1.1 只改了提示文字。上述五个版本各通过 72 项自检。两份旧版包在 1.20.2 测试服上各通过 13 项自检，未在 1.19.4、1.20 或 1.20.1 原生服务端复测。构建清单覆盖 25 个目标版本，未逐一启动。

要复查，请在测试世界里执行 `/function headreg:test/run`。等 `/scoreboard players get #done headreg.test` 返回 1，再读 `#calls`、`#pass` 和 `#fail`。主线预期 72 项，旧版预期 13 项。线上排查单份档案可用 `/function headreg:api/audit`，它只检查执行者的档案，不会自动修复。

从仓库根目录执行以下命令可重建发行包并完成静态检查。第一条会写入 `dist/`。每份压缩包对应的版本和校验值见同次发布的 `manifest.json` 和 `SHA256SUMS.txt`。

```sh
node .github/tools/build_variants.mjs
node .github/tools/check_leak.mjs
node .github/tools/check_pack.mjs
node .github/tools/check_dist.mjs
```
