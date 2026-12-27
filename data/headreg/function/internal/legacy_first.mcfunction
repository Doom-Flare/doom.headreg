data remove storage headreg:data root.working_data.legacy_date
function headreg:internal/tz_rw {p:"first_sec",d:"legacy_date"}
scoreboard players set #ui_date headreg.calc 0
execute if data storage headreg:data root.working_data.legacy_date unless data storage headreg:data root.working_data{legacy_date:"-"} unless data storage headreg:data root.working_data{legacy_date:""} run scoreboard players set #ui_date headreg.calc 1
execute if score #ui_date headreg.calc matches 0 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.first","fallback":"首次登记  ","color":"gray"},{"translate":"headreg.ui.missing","fallback":"暂无可用时间","color":"dark_gray"}]
execute if score #ui_date headreg.calc matches 1 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.first","fallback":"首次登记  ","color":"gray"},{"nbt":"root.working_data.legacy_date","storage":"headreg:data","color":"aqua"},{"text":" ","color":"gray"},{"nbt":"tz","storage":"headreg:config","color":"dark_gray"}]
