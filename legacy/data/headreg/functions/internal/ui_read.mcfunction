# 只按执行者本人的编号读取。
scoreboard players set #ui_ok headreg.calc 0
scoreboard players set #qid headreg.calc 0
execute if score @s headreg.id matches 1.. run scoreboard players operation #qid headreg.calc = @s headreg.id
data remove storage headreg:tmp cur
execute if score #qid headreg.calc matches 1.. run scoreboard players operation #cur headreg.rec = #qid headreg.calc
execute if score #qid headreg.calc matches 1.. run function headreg:internal/pull_data
execute if data storage headreg:tmp cur run scoreboard players set #ui_ok headreg.calc 1
execute if score #ui_ok headreg.calc matches 0 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.cmd.need_register_bucket","fallback":"找不到你的档案。请重新进服或联系管理员。","color":"yellow"}]
# 检出编号冲突时拒绝自助读档。管理员诊断保留只读查看入口。
data remove storage headreg:tmp ui_uuid
scoreboard players set #ui_diff headreg.calc 1
execute if data storage headreg:tmp cur.id run data modify storage headreg:tmp ui_uuid set from storage headreg:tmp cur.id
execute if data storage headreg:tmp ui_uuid if data entity @s UUID store success score #ui_diff headreg.calc run data modify storage headreg:tmp ui_uuid set from entity @s UUID
data remove storage headreg:tmp ui_uuid
execute if score #ui_ok headreg.calc matches 1 if score #ui_diff headreg.calc matches 1 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.no_access","fallback":"档案与当前玩家不符，请联系管理员。","color":"red"}]
execute if score #ui_diff headreg.calc matches 1 if score #ui_direct headreg.calc matches 0 run scoreboard players set #ui_ok headreg.calc 0
