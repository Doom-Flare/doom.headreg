# headreg:api/query —— 读回执行者自己已登记的记录并用 tellraw 显示
# 用法：execute as <player> run function headreg:api/query
execute unless score @s headreg.id matches 1.. run tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.cmd.need_register","fallback":"还没有你的档案。请重新进服或联系管理员。","color":"yellow"}]
execute unless score @s headreg.id matches 1.. run return 0
execute store result storage headreg:data root.target_id int 1 run scoreboard players get @s headreg.id
data remove storage headreg:data root.working_data
function headreg:internal/pull_data with storage headreg:data root
execute unless data storage headreg:data root.working_data run tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.cmd.need_register_bucket","fallback":"找不到你的档案。请重新进服或联系管理员。","color":"yellow"}]
execute unless data storage headreg:data root.working_data run return 0
# 显示前先按当前时区把档案级时间串从 *_sec 重渲染一遍（now/last_leave 由 format_now / format_leave 现算）
function headreg:internal/tz_refresh_one
tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.api.query.header","fallback":"我的档案","color":"gold"}]
tellraw @s [{"translate":"headreg.field.name","fallback":"  玩家 ","color":"gray"},{"nbt":"root.working_data.name","storage":"headreg:data","color":"white"},{"translate":"headreg.field.id","fallback":"  编号 ","color":"gray"},{"score":{"name":"@s","objective":"headreg.id"},"color":"white"}]
execute if data storage headreg:data root.working_data{premium:1b} run tellraw @s [{"translate":"headreg.field.premium","fallback":"  皮肤纹理 ","color":"gray"},{"translate":"headreg.value.premium_yes","fallback":"已读取","color":"green"}]
execute unless data storage headreg:data root.working_data{premium:1b} run tellraw @s [{"translate":"headreg.field.premium","fallback":"  皮肤纹理 ","color":"gray"},{"translate":"headreg.value.premium_no","fallback":"未读取到","color":"red"}]
tellraw @s [{"text":"  UUID ","color":"gray"},{"nbt":"root.working_data.uuid_str","storage":"headreg:data","color":"white"}]
tellraw @s [{"text":"  ts_ms: ","color":"gray"},{"nbt":"root.working_data.ts_ms","storage":"headreg:data","color":"aqua"},{"text":"  ts_sec: ","color":"gray"},{"nbt":"root.working_data.ts_sec","storage":"headreg:data","color":"aqua"}]
tellraw @s [{"translate":"headreg.field.first_seen","fallback":"  首次档案时间 ","color":"gray"},{"nbt":"root.working_data.first_date_str","storage":"headreg:data","color":"yellow"},{"translate":"headreg.field.this_seen","fallback":"  本次档案时间 ","color":"gray"},{"nbt":"root.working_data.date_str","storage":"headreg:data","color":"gold"}]
function headreg:internal/format_now
function headreg:internal/format_leave
function headreg:internal/session_stats
tellraw @s [{"translate":"headreg.field.now","fallback":"  当前时间 ","color":"gray"},{"nbt":"root.working_data.now_date_str","storage":"headreg:data","color":"aqua"},{"translate":"headreg.field.zone","fallback":"  时区 ","color":"dark_gray"},{"nbt":"tz","storage":"headreg:config","color":"dark_gray"},{"translate":"headreg.hint.clock_derived","fallback":"  （按游戏刻推算）","color":"dark_gray"}]
tellraw @s [{"translate":"headreg.field.session_play","fallback":"  本次在线 ","color":"gray"},{"score":{"name":"#sm","objective":"headreg.calc"},"color":"green"},{"translate":"headreg.unit.minute","fallback":" 分 ","color":"gray"},{"score":{"name":"#ss","objective":"headreg.calc"},"color":"green"},{"translate":"headreg.field.total_play_mid","fallback":" 秒   累计在线 ","color":"gray"},{"score":{"name":"#tm","objective":"headreg.calc"},"color":"green"},{"translate":"headreg.unit.minute","fallback":" 分 ","color":"gray"},{"score":{"name":"#ts2","objective":"headreg.calc"},"color":"green"},{"translate":"headreg.unit.second","fallback":" 秒","color":"gray"}]
execute unless data storage headreg:data root.working_data{settled:1b} run tellraw @s [{"translate":"headreg.field.prev","fallback":"  上次会话  ","color":"gray"},{"translate":"headreg.value.first_register","fallback":"暂无记录","color":"dark_gray"}]
execute if data storage headreg:data root.working_data{settled:1b,prev_clean:1b} run tellraw @s [{"translate":"headreg.field.leave_count","fallback":"  累计离开 ","color":"gray"},{"score":{"name":"@s","objective":"headreg.leave"},"color":"white"},{"translate":"headreg.field.last_leave","fallback":" 次   上次离开时间（估算） ","color":"gray"},{"nbt":"root.working_data.last_leave_str","storage":"headreg:data","color":"yellow"}]
execute if data storage headreg:data root.working_data{settled:1b,prev_clean:0b} run tellraw @s [{"translate":"headreg.field.prev","fallback":"  上次会话  ","color":"gray"},{"translate":"headreg.value.no_leave_ts","fallback":"未记录离开时间。","color":"yellow"}]
execute if data storage headreg:data root.working_data{settled:1b,prev_clean:1b,exit_kind:"global"} run tellraw @s [{"translate":"headreg.field.prev_exit","fallback":"  上次离线情况  ","color":"gray"},{"translate":"headreg.exit.peers","fallback":"另有 %s 条记录显示了相近的离线时间。","with":[{"nbt":"root.working_data.exit_peers","storage":"headreg:data"}],"color":"yellow"}]
execute if data storage headreg:data root.working_data{settled:1b,prev_clean:1b,exit_kind:"personal"} run tellraw @s [{"translate":"headreg.field.prev_exit","fallback":"  上次离线情况  ","color":"gray"},{"translate":"headreg.exit.seen","fallback":"查了另外 %s 份档案，没找到离线时间相近的记录。","with":[{"nbt":"root.working_data.exit_seen","storage":"headreg:data"}],"color":"aqua"}]
execute if data storage headreg:data root.working_data{settled:1b,prev_clean:1b,exit_kind:"solo"} run tellraw @s [{"translate":"headreg.field.prev_exit","fallback":"  上次离线情况  ","color":"gray"},{"translate":"headreg.value.exit_solo","fallback":"没有其他档案可供比较。","color":"dark_aqua"}]
execute if data storage headreg:data root.working_data{prev_clean:0b} run tellraw @s [{"translate":"headreg.field.prev_exit_raw","fallback":"  上次离线情况  ","color":"gray"},{"translate":"headreg.value.no_prev_exit","fallback":"缺少离开记录，无法判断。","color":"yellow"}]
execute if data storage headreg:data root.working_data{settled:1b} if data storage headreg:data root.working_data.prev_play run tellraw @s [{"translate":"headreg.field.prev_play","fallback":"  上次在线时长（游戏刻） ","color":"gray"},{"nbt":"root.working_data.prev_play","storage":"headreg:data","color":"white"}]
tellraw @s [{"translate":"headreg.field.reg_count","fallback":"  登记次数 ","color":"gray"},{"nbt":"root.working_data.reg_count","storage":"headreg:data","color":"white"}]
tellraw @s [{"translate":"headreg.field.fetched_at","fallback":"  登记时的游戏刻 ","color":"gray"},{"nbt":"root.working_data.fetched_at","storage":"headreg:data","color":"white"}]
data remove storage headreg:data root.target_id
