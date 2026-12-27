# headreg:internal/settle_session —— 结算「上一段会话」
# 前置：@s 为玩家；#settle_pending == 1；working_data 已就绪，且时钟已被本次档案校正过
# 下次进服时，按已保存的游玩刻数差结算时长，按最后在线刻估算时间。
# 存档回退会影响二者，离开计分无法确定退出原因或时长是否完整。
# 写回：直接写进 working_data，随后由 register 的 push_data 一并入桶
execute unless score @s headreg.id matches 1.. run return 0
execute unless score #settle_pending headreg.calc matches 1 run return 0
# 只比较首次进服快照和有效起点。-1 表示时长未知，不影响离线刻和同伴统计。
scoreboard players set #sp headreg.calc -1
execute if score @s headreg.join_play matches 0.. if score @s hr.play >= @s headreg.join_play run scoreboard players operation #sp headreg.calc = @s hr.play
execute if score #sp headreg.calc matches 0.. run scoreboard players operation #sp headreg.calc -= @s headreg.join_play
execute if score #sp headreg.calc matches 0.. store result storage headreg:data root.working_data.prev_play int 1 run scoreboard players get #sp headreg.calc
execute if score #sp headreg.calc matches 0.. run data modify storage headreg:data root.working_data.settled set value 1b

scoreboard players operation #tt headreg.calc = @s headreg.last_seen
# 最新一次单独保存。旧刻按从新到旧排列，最多九次，旧档首个 last_exit_tick 也能接续。
execute if score @s headreg.last_seen matches 0.. if data storage headreg:data root.prev.last_exit_tick run data modify storage headreg:data root.working_data.older_exit_ticks prepend from storage headreg:data root.prev.last_exit_tick
execute if data storage headreg:data root.working_data.older_exit_ticks[9] run data remove storage headreg:data root.working_data.older_exit_ticks[9]
execute if score @s headreg.last_seen matches 0.. store result storage headreg:data root.working_data.last_exit_tick int 1 run scoreboard players get @s headreg.last_seen
function headreg:internal/clock_from_tick

# 使用首次尝试时的同伴统计，重试和管理员补登都沿用同一份。
scoreboard players operation #seen headreg.calc = @s hr.others
scoreboard players operation #glob headreg.calc = @s hr.peers
execute store result storage headreg:data root.working_data.exit_peers int 1 run scoreboard players get #glob headreg.calc
execute store result storage headreg:data root.working_data.exit_seen int 1 run scoreboard players get #seen headreg.calc
execute if score #glob headreg.calc matches 1.. run data modify storage headreg:data root.working_data.exit_kind set value "global"
execute if score #glob headreg.calc matches 0 run data modify storage headreg:data root.working_data.exit_kind set value "personal"
execute if score #seen headreg.calc matches 0 run data modify storage headreg:data root.working_data.exit_kind set value "solo"

execute store result storage headreg:diag root.d_tt int 1 run scoreboard players get #tt headreg.calc
execute store result storage headreg:diag root.d_bt int 1 run scoreboard players get #bt headreg.calc
execute store result storage headreg:diag root.d_bs int 1 run scoreboard players get #bs headreg.calc
execute store result storage headreg:diag root.d_d int 1 run scoreboard players get #d headreg.calc
execute store result storage headreg:diag root.d_sec int 1 run scoreboard players get #sec headreg.calc
execute store result storage headreg:diag root.d_gt int 1 run scoreboard players get #gt headreg.calc
execute store result storage headreg:diag root.d_play int 1 run scoreboard players get #sp headreg.calc
data modify storage headreg:diag root.phase set value "settle-after"

# 没有有效时长或时钟锚点时不写日期。
execute if score #sp headreg.calc matches 0.. if score #sec headreg.calc matches 1.. store result storage headreg:data root.working_data.last_leave_sec int 1 run scoreboard players get #sec headreg.calc

# prev_clean 只表示离开计分是否增加。没有基准、读数无效或计数倒退时，两项均留空。
# 用首次进服快照，失败重试不改读数。working_data 是新建的，只有手动刷新才继承旧值。
scoreboard players set #lv headreg.calc -1
execute if score @s headreg.join_leave matches 0.. if score @s hr.leave >= @s headreg.join_leave run scoreboard players operation #lv headreg.calc = @s hr.leave
execute if score #lv headreg.calc matches 0.. run scoreboard players operation #lv headreg.calc -= @s headreg.join_leave
execute if score #lv headreg.calc matches 0.. store result storage headreg:data root.working_data.prev_leave int 1 run scoreboard players get #lv headreg.calc
execute if score #lv headreg.calc matches 1.. run data modify storage headreg:data root.working_data.prev_clean set value 1b
execute if score #lv headreg.calc matches 0 run data modify storage headreg:data root.working_data.prev_clean set value 0b

# 历史会话：把本段写进 root.session，由 register 第 6b 步在 push_data 之后追加进分桶
# （不能在 push 之前放，push_data 会整体覆盖 data，历史会被抹掉）
# history 按整秒保存。不到一秒仍有准确刻数，但不生成起止时间相同的记录。
execute if score #sp headreg.calc matches 20.. if score #sec headreg.calc matches 1.. run function headreg:internal/build_session
