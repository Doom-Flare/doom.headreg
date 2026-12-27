# 结算上次在线。手动刷新不动旧结果，进服时只结算有起点的一段。
data remove storage headreg:tmp session
scoreboard players set #sabort headreg.calc 0
execute unless score #cur headreg.rec matches 1.. run scoreboard players set #sabort headreg.calc 1
execute unless data storage headreg:tmp prev run scoreboard players set #sabort headreg.calc 1
execute unless score #settle_pending headreg.calc matches 1 run scoreboard players set #sabort headreg.calc 1
# cur 是整份旧档。新一段不能沿用上一段的离开日期和分类。
execute if score #sabort headreg.calc matches 0 run data remove storage headreg:tmp cur.settled
execute if score #sabort headreg.calc matches 0 run data remove storage headreg:tmp cur.prev_play
execute if score #sabort headreg.calc matches 0 run data remove storage headreg:tmp cur.last_leave_sec
execute if score #sabort headreg.calc matches 0 run data remove storage headreg:tmp cur.exit_kind
execute if score #sabort headreg.calc matches 0 run data remove storage headreg:tmp cur.exit_peers

# 升级缺少起点或统计倒退时，仅在登记成功后重新建立起点。
execute unless score @s headreg.join_play matches 0.. run scoreboard players set #sabort headreg.calc 1
execute unless score @s hr.play >= @s headreg.join_play run scoreboard players set #sabort headreg.calc 1
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #pp headreg.calc = @s hr.play
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #pp headreg.calc -= @s headreg.join_play
execute if score #sabort headreg.calc matches 0 store result storage headreg:tmp cur.prev_play int 1 run scoreboard players get #pp headreg.calc
execute if score #sabort headreg.calc matches 0 run data modify storage headreg:tmp cur.settled set value 1b

# 游玩刻数不依赖时钟。只有可靠的离开时间才能用于日期、分类和历史。
execute unless score #now headreg.calc matches 1.. run scoreboard players set #sabort headreg.calc 1
execute unless score @s headreg.last_seen matches 1.. run scoreboard players set #sabort headreg.calc 1
execute if score @s headreg.last_seen > #now headreg.calc run scoreboard players set #sabort headreg.calc 1
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #out headreg.calc = @s headreg.last_seen
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #dur headreg.calc = #pp headreg.calc
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #dur headreg.calc /= #k20 headreg.calc
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #in headreg.calc = #out headreg.calc
execute if score #sabort headreg.calc matches 0 run scoreboard players operation #in headreg.calc -= #dur headreg.calc
execute unless score #in headreg.calc matches 1.. run scoreboard players set #sabort headreg.calc 1

# 两个全局哨兵都与本次结算的离开时间比较，排除本人。
scoreboard players set #p1 headreg.calc 0
scoreboard players set #p2 headreg.calc 0
scoreboard players set #gn headreg.calc 0
scoreboard players set #p1id headreg.calc 0
scoreboard players set #p2id headreg.calc 0
scoreboard players operation #myid headreg.calc = #cur headreg.rec
execute if score #sabort headreg.calc matches 0 store result score #p1 headreg.calc run data get storage headreg:data root.g_last
execute if score #sabort headreg.calc matches 0 store result score #p2 headreg.calc run data get storage headreg:data root.g_last2
execute if score #sabort headreg.calc matches 0 store result score #p1id headreg.calc run data get storage headreg:data root.g_last_id
execute if score #sabort headreg.calc matches 0 store result score #p2id headreg.calc run data get storage headreg:data root.g_last2_id
execute if score #sabort headreg.calc matches 0 store result score #gn headreg.calc run data get storage headreg:data root.g_n
scoreboard players operation #d1 headreg.calc = #p1 headreg.calc
scoreboard players operation #d1 headreg.calc -= #out headreg.calc
scoreboard players operation #d2 headreg.calc = #p2 headreg.calc
scoreboard players operation #d2 headreg.calc -= #out headreg.calc
# kind: 1=global 2=solo 3=personal
# 哨兵槽里存了「是谁离开留下的」（g_last_id / g_last2_id），比 id 为 #cur 的那条是我自己的旧段，
# 必须跳过 —— 否则「只有我一个人玩」会被自己的历史判成 global。
scoreboard players set #kind headreg.calc 3
execute if score #sabort headreg.calc matches 0 if score #p1 headreg.calc matches 1.. unless score #p1id headreg.calc = #myid headreg.calc if score #d1 headreg.calc matches -2..2 run scoreboard players set #kind headreg.calc 1
execute if score #sabort headreg.calc matches 0 unless score #kind headreg.calc matches 1 if score #p2 headreg.calc matches 1.. unless score #p2id headreg.calc = #myid headreg.calc if score #d2 headreg.calc matches -2..2 run scoreboard players set #kind headreg.calc 1
# solo 判据：全服只分配过 1 个编号（= 除我之外没有任何登记玩家）。用 #init 而不是 g_n，
# 因为 g_n 只数结算次数，单人玩家第二次结算就会被误判成 personal。
execute if score #sabort headreg.calc matches 0 unless score #kind headreg.calc matches 1 unless score #init headreg.next matches 2.. run scoreboard players set #kind headreg.calc 2

# 5) 写回记录字段
# §11：legacy 只能给出布尔式的 global，数不出同批人数，exit_peers 恒 0
execute if score #sabort headreg.calc matches 0 run data modify storage headreg:tmp cur.exit_peers set value 0
execute if score #sabort headreg.calc matches 0 run execute store result storage headreg:tmp cur.last_leave_sec int 1 run scoreboard players get #out headreg.calc
execute if score #sabort headreg.calc matches 0 if score #kind headreg.calc matches 1 run data modify storage headreg:tmp cur.exit_kind set value "global"
execute if score #sabort headreg.calc matches 0 if score #kind headreg.calc matches 2 run data modify storage headreg:tmp cur.exit_kind set value "solo"
execute if score #sabort headreg.calc matches 0 if score #kind headreg.calc matches 3 run data modify storage headreg:tmp cur.exit_kind set value "personal"

# 6) 历史段：dur==0 表示没有任何观测跨过，不写零长段污染 history
execute if score #sabort headreg.calc matches 0 if score #dur headreg.calc matches 1.. run function headreg:internal/build_session

# 7) 哨兵推进：g_last2 ← g_last ← #out；g_n + 1（只动 §11 的三个固定路径）
execute if score #sabort headreg.calc matches 0 if data storage headreg:data root.g_last run data modify storage headreg:data root.g_last2 set from storage headreg:data root.g_last
execute if score #sabort headreg.calc matches 0 if data storage headreg:data root.g_last_id run data modify storage headreg:data root.g_last2_id set from storage headreg:data root.g_last_id
execute if score #sabort headreg.calc matches 0 run execute store result storage headreg:data root.g_last int 1 run scoreboard players get #out headreg.calc
execute if score #sabort headreg.calc matches 0 run execute store result storage headreg:data root.g_last_id int 1 run scoreboard players get #myid headreg.calc
execute if score #sabort headreg.calc matches 0 run scoreboard players add #gn headreg.calc 1
execute if score #sabort headreg.calc matches 0 run execute store result storage headreg:data root.g_n int 1 run scoreboard players get #gn headreg.calc
scoreboard players set #settle_pending headreg.calc 0
