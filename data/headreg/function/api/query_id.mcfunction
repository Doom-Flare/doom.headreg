# headreg:api/query_id —— 按数字 id 查询任意已登记玩家（含历史会话）
# 用法（OP / 控制台）：/execute as <查看者> run function headreg:api/query_id {id:10}
# 用法（普通玩家）：先 /trigger headreg.qlist set 1 找自己的编号，再 /trigger headreg.query set 10
# 注意：结果是用 tellraw 打给 @s，所以必须在「以某个玩家身份执行」时才有输出
# 显示前先把这条记录的时间串按当前时区从 *_sec 重渲染（幂等；缺 *_sec 的老数据保持原样）
scoreboard players set #qid headreg.calc 0
$execute if data storage headreg:data root.$(id).data run scoreboard players set #qid headreg.calc $(id)
execute store result storage headreg:scan adisp.id int 1 run scoreboard players get #qid headreg.calc
$execute if data storage headreg:data root.$(id).data run function headreg:internal/tz_rec_all with storage headreg:scan adisp
$execute unless data storage headreg:data root.$(id).data run tellraw @s [{"text":"[headreg] ","color":"gray"},{"translate":"headreg.cmd.no_such_id","fallback":"找不到编号为 %s 的档案。","with":["$(id)"],"color":"red"}]
$execute if data storage headreg:data root.$(id).data run tellraw @s [{"text":"[headreg] ","color":"gray"},{"text":"#$(id) ","color":"dark_gray"},{"nbt":"root.$(id).data.name","storage":"headreg:data","color":"white"},{"translate":"headreg.qid.premium","fallback":"   皮肤纹理标记（1 有，0 无） ","color":"gray"},{"nbt":"root.$(id).data.premium","storage":"headreg:data","color":"green"}]
$execute if data storage headreg:data root.$(id).data run tellraw @s [{"translate":"headreg.qid.first","fallback":"  首次档案时间 ","color":"gray"},{"nbt":"root.$(id).data.first_date_str","storage":"headreg:data","color":"yellow"},{"translate":"headreg.qid.this","fallback":"   本次档案时间 ","color":"gray"},{"nbt":"root.$(id).data.date_str","storage":"headreg:data","color":"gold"},{"translate":"headreg.field.zone","fallback":"  时区 ","color":"dark_gray"},{"nbt":"tz","storage":"headreg:config","color":"dark_gray"}]
$execute if data storage headreg:data root.$(id).data run tellraw @s [{"translate":"headreg.qid.reg","fallback":"  登记 ","color":"gray"},{"nbt":"root.$(id).data.reg_count","storage":"headreg:data","color":"white"},{"translate":"headreg.qid.leave","fallback":" 次   上次会话离开 ","color":"gray"},{"nbt":"root.$(id).data.prev_leave","storage":"headreg:data","color":"white"},{"translate":"headreg.qid.prevplay","fallback":" 次   上次在线 ","color":"gray"},{"nbt":"root.$(id).data.prev_play","storage":"headreg:data","color":"white"},{"text":" tick","color":"dark_gray"}]
$execute if data storage headreg:data root.$(id).data run tellraw @s [{"text":"  UUID ","color":"gray"},{"nbt":"root.$(id).data.uuid_str","storage":"headreg:data","color":"dark_aqua"}]

# 历史会话（最多 10 段，旧 → 新）
scoreboard players set #qlen headreg.calc 0
$execute store result score #qlen headreg.calc run data get storage headreg:data root.$(id).data.history
scoreboard players set #qi headreg.calc 1
execute if score #qlen headreg.calc matches 1.. run tellraw @s [{"translate":"headreg.qid.history","fallback":"  在线记录共 ","color":"gray"},{"score":{"name":"#qlen","objective":"headreg.calc"},"color":"white"},{"translate":"headreg.qid.history_order","fallback":" 段（从早到晚）","color":"dark_gray"}]
execute if score #qlen headreg.calc matches 1.. run function headreg:internal/render_history
$execute if data storage headreg:data root.$(id).data if score #qlen headreg.calc matches ..0 run tellraw @s [{"translate":"headreg.qid.history_empty","fallback":"  暂无完整记录。下次进服时，有起止时间的会话会记入历史。","color":"dark_gray"}]
