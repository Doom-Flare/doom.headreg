tellraw @s [{"text":"","color":"gray"},{"text":"[HeadReg] ","color":"dark_gray"},{"text":"#","color":"gold"},{"score":{"name":"#qid","objective":"headreg.calc"},"color":"gold"},{"text":"  ","color":"gray"},{"nbt":"root.working_data.name","storage":"headreg:data","color":"white"}]
function headreg:internal/ui_identity
tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.count","fallback":"登记次数  ","color":"gray"},{"nbt":"root.working_data.reg_count","storage":"headreg:data","color":"white"}]
function headreg:internal/tz_refresh_one
function headreg:internal/ui_profile_time
execute if data storage headreg:data root.working_data.uuid_str run tellraw @s [{"text":"","color":"gray"},{"text":"UUID  ","color":"gray"},{"nbt":"root.working_data.uuid_str","storage":"headreg:data","color":"dark_aqua"}]
function headreg:internal/ui_prev
scoreboard players set #ui_short headreg.calc 0
function headreg:internal/ui_history
