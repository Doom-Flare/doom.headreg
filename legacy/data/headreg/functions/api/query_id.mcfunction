# headreg:api/query_id —— 按数字 id 查询任意已登记玩家（含最近 10 段历史）
# 前置：#qid headreg.calc ≥ 1；@s = 接收 tellraw 的玩家
# 后置：headreg:tmp cur 已清（渲染完就收，避免残留到下一个人）
# 说明：legacy 无宏，记录一次读到 headreg:tmp cur 后整段渲染；日期用 14 个一位分数现拼（§4，不存 date_str）。
scoreboard players set #qabort headreg.calc 0
execute unless score #qid headreg.calc matches 1.. run scoreboard players set #qabort headreg.calc 1

# 1) 读记录
execute if score #qabort headreg.calc matches 0 run scoreboard players operation #cur headreg.rec = #qid headreg.calc
execute if score #qabort headreg.calc matches 0 run function headreg:internal/pull_data
execute if score #qabort headreg.calc matches 0 unless score #hit headreg.rec matches 1 run tellraw @s [{"text":"[headreg] ","color":"gray"},{"translate":"headreg.cmd.no_such_id_prefix","fallback":"找不到编号为 ","color":"red"},{"score":{"name":"#qid","objective":"headreg.calc"},"color":"red"},{"translate":"headreg.cmd.no_such_id_suffix","fallback":" 的档案。","color":"red"}]
execute if score #qabort headreg.calc matches 0 unless score #hit headreg.rec matches 1 run scoreboard players set #qabort headreg.calc 1
execute if score #qabort headreg.calc matches 0 run function headreg:internal/ui_numbered
data remove storage headreg:tmp cur
