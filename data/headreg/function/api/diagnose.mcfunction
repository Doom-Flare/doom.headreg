execute if data storage headreg:meta legacy_pending run function headreg:internal/legacy_wait
execute if data storage headreg:meta legacy_pending run return 0
# 管理命令由玩家直接执行，依赖原版 /function 权限。
scoreboard players set #ui_direct headreg.calc 1
function headreg:internal/ui_read
execute if score #ui_ok headreg.calc matches 1 run function headreg:internal/ui_show_diagnostic
data remove storage headreg:data root.working_data
scoreboard players set #ui_direct headreg.calc 0
