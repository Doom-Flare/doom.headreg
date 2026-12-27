execute if data storage headreg:meta legacy_pending run function headreg:internal/legacy_wait
execute if data storage headreg:meta legacy_pending run return 0
# headreg:api/query_id —— 按数字 id 查询任意已登记玩家（含历史会话）
# 用法（OP / 控制台）：/execute as <查看者> run function headreg:api/query_id {id:10}
# 用法（普通玩家）：先 /trigger headreg.qlist set 1 找自己的编号，再 /trigger headreg.query set 10
# 注意：结果是用 tellraw 打给 @s，所以必须在「以某个玩家身份执行」时才有输出
# 显示前先把这条记录的时间串按当前时区从 *_sec 重渲染（幂等；缺 *_sec 的老数据保持原样）
scoreboard players set #qid headreg.calc 0
$execute if data storage headreg:data root.$(id).data run scoreboard players set #qid headreg.calc $(id)
$execute unless data storage headreg:data root.$(id).data run tellraw @s [{"text":"[headreg] ","color":"gray"},{"translate":"headreg.cmd.no_such_id","fallback":"找不到编号为 %s 的档案。","with":["$(id)"],"color":"red"}]
data remove storage headreg:data root.working_data
$execute if data storage headreg:data root.$(id).data run data modify storage headreg:data root.working_data set from storage headreg:data root.$(id).data
execute if data storage headreg:data root.working_data run function headreg:internal/ui_numbered
data remove storage headreg:data root.working_data
data remove storage headreg:scan adisp
