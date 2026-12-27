# 旧版首次登记秒数单独渲染，不改原记录，也不当作皮肤档案时间。
execute if data storage headreg:data root.working_data.first_sec run function headreg:internal/legacy_first
execute if data storage headreg:data root.working_data.first_sec run return 0
scoreboard players set #ui_date headreg.calc 0
execute if data storage headreg:data root.working_data.first_date_str unless data storage headreg:data root.working_data{first_date_str:"-"} unless data storage headreg:data root.working_data{first_date_str:""} run scoreboard players set #ui_date headreg.calc 1
execute if score #ui_date headreg.calc matches 0 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.profile_time","fallback":"首次档案时间  ","color":"gray"},{"translate":"headreg.ui.missing","fallback":"暂无可用时间","color":"dark_gray"}]
execute if score #ui_date headreg.calc matches 1 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.profile_time","fallback":"首次档案时间  ","color":"gray"},{"nbt":"root.working_data.first_date_str","storage":"headreg:data","color":"aqua"},{"text":" ","color":"gray"},{"nbt":"tz","storage":"headreg:config","color":"dark_gray"}]
