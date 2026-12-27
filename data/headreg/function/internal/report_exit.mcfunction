# 登记、本人查询和按编号查询共用存档读数。旧版只写过 prev_clean 的档案也按未知处理。
scoreboard players set #shown_leave headreg.calc -1
$execute if data storage headreg:data $(path).prev_leave store result score #shown_leave headreg.calc run data get storage headreg:data $(path).prev_leave
$execute unless data storage headreg:data $(path){prev_clean:1b} if score #shown_leave headreg.calc matches 1.. run scoreboard players set #shown_leave headreg.calc -1
$execute unless data storage headreg:data $(path){prev_clean:0b} if score #shown_leave headreg.calc matches 0 run scoreboard players set #shown_leave headreg.calc -1
execute if score #shown_leave headreg.calc matches ..-1 run tellraw @s {"translate":"headreg.leave.unknown","fallback":"  无法确认离开次数是否增加。上段时长按保存的游玩刻数计算，可能不完整。","color":"yellow"}
execute if score #shown_leave headreg.calc matches 0 run tellraw @s {"translate":"headreg.leave.none","fallback":"  未检测到新增离开记录。上段时长按保存的游玩刻数计算，可能不完整。","color":"yellow"}
execute unless score #shown_leave headreg.calc matches 1.. run return 0
tellraw @s [{"translate":"headreg.leave.delta","fallback":"  上段新增离开记录  ","color":"gray"},{"score":{"name":"#shown_leave","objective":"headreg.calc"},"color":"white"}]
$execute if data storage headreg:data $(path){exit_kind:"global"} run tellraw @s {"translate":"headreg.compare.peers","fallback":"  另有 %s 条在线记录与本次相差不超过 2 刻。","color":"aqua","with":[{"nbt":"$(path).exit_peers","storage":"headreg:data"}]}
$execute if data storage headreg:data $(path){exit_kind:"personal"} run tellraw @s {"translate":"headreg.compare.seen","fallback":"  对比了另外 %s 份档案，未找到相差 2 刻以内的在线记录。","color":"aqua","with":[{"nbt":"$(path).exit_seen","storage":"headreg:data"}]}
$execute if data storage headreg:data $(path){exit_kind:"solo"} run tellraw @s {"translate":"headreg.compare.solo","fallback":"  没有其他玩家的记录可供比较。","color":"aqua"}
