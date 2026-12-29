# headreg:load —— 数据包加载 / 服务器启动时执行一次（legacy 基础层，1.19.4 / 1.20 / 1.20.1）
# 每次加载都自愈：建表、常量、/trigger 开关、中转实体。
# 首次加载用 storage headreg:meta 的标记位做一次性初始化（objective 已存在时 add 会报错，故只做一次）。
execute unless data storage headreg:meta obj run function headreg:internal/first_init
data modify storage headreg:meta obj set value 1b
function headreg:internal/constants
# 旧版没有独立的发号记录。首次升级时也要计入清档留下的空槽。
execute unless data storage headreg:meta issued run function headreg:internal/reserved_max
function headreg:internal/sync_counter
# reload 不会重新走 on_join，这里补一次：为已在线的玩家开放 /trigger 自助查询
scoreboard players enable @a headreg.query
scoreboard players enable @a headreg.qlist
# 中转实体：forceload 提交后区块要到下一 tick 才真正加载，ensure_display 自带预算重试（#k_retry = 200，约 10 秒）
function headreg:internal/ensure_display
# load 时世界还没开始走 tick，time query gametime 读到 0，故延后 1 tick 再打卡
schedule function headreg:internal/mark_boot 1t replace

execute unless data storage headreg:meta access1 run function headreg:internal/setup_access
execute unless data storage headreg:meta skin_score run scoreboard objectives add hr.skin dummy
execute unless data storage headreg:meta skin_score run data modify storage headreg:meta skin_score set value 1b
execute unless data storage headreg:config access run data modify storage headreg:config access set value "self"
# 已经安装过旧版的世界不会再执行 first_init，单独补建游玩统计。
execute unless data storage headreg:meta legacy_time1 run scoreboard objectives add headreg.play minecraft.custom:minecraft.play_time
execute unless data storage headreg:meta legacy_time1 run scoreboard objectives add headreg.join_play dummy
execute unless data storage headreg:meta legacy_time1 run scoreboard objectives add hr.play dummy
data modify storage headreg:meta legacy_time1 set value 1b

# 玩家按钮只携带页签编号，不接受目标玩家或诊断操作。
execute unless data storage headreg:meta ui1 run scoreboard objectives add headreg.ui trigger
data modify storage headreg:meta ui1 set value 1b
scoreboard players enable @a headreg.ui
