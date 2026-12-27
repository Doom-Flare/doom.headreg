# 仅对真实玩家做归属预检。离线编号无法由 @a 枚举。
scoreboard players set #ui_direct headreg.calc 0
function headreg:internal/ui_read
scoreboard players set #holders headreg.calc 0
execute as @a if score @s headreg.id = #qid headreg.calc run scoreboard players add #holders headreg.calc 1
scoreboard players set #limit headreg.calc 0
execute if data storage headreg:meta issued store result score #limit headreg.calc run data get storage headreg:meta issued
execute unless score #holders headreg.calc matches 1 run scoreboard players set #ui_ok headreg.calc 0
execute unless score #init headreg.next >= #qid headreg.calc run scoreboard players set #ui_ok headreg.calc 0
execute unless score #init headreg.next >= #limit headreg.calc run scoreboard players set #ui_ok headreg.calc 0
scoreboard players set #owner_bad headreg.calc 1
execute if data storage headreg:data root.working_data.name run function headreg:internal/legacy_name with storage headreg:data root.working_data
execute if score #owner_bad headreg.calc matches 1 run scoreboard players set #ui_ok headreg.calc 0
data remove storage headreg:data root.working_data
execute if score #ui_ok headreg.calc matches 0 run tellraw @s [{"translate":"headreg.audit.err.owner","fallback":"[audit] 编号或归属异常。请核对发号计数、在线重号和档案 UUID。","color":"red"}]
