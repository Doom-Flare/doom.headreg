# 普通玩家入口。目标始终是 @s。
scoreboard players set #ui_direct headreg.calc 0
function headreg:internal/ui_read
execute if score #ui_ok headreg.calc matches 1 run function headreg:internal/ui_show_profile
data remove storage headreg:data root.working_data
scoreboard players set #ui_direct headreg.calc 0
