# 成功登记固定五条消息。详细数据仅按需查询。
execute if data storage headreg:data root.working_data{reg_count:1} run tellraw @s [{"text":"","color":"gray"},{"text":"[HeadReg] ","color":"dark_gray"},{"translate":"headreg.ui.welcome","fallback":"欢迎，%s！","color":"green","with":[{"selector":"@s","color":"white"}]},{"text":"  #","color":"gold"},{"score":{"name":"@s","objective":"headreg.id"},"color":"gold"}]
execute unless data storage headreg:data root.working_data{reg_count:1} if score #ui_manual headreg.calc matches 0 run tellraw @s [{"text":"","color":"gray"},{"text":"[HeadReg] ","color":"dark_gray"},{"translate":"headreg.ui.back","fallback":"欢迎回来，%s！","color":"green","with":[{"selector":"@s","color":"white"}]},{"text":"  #","color":"gold"},{"score":{"name":"@s","objective":"headreg.id"},"color":"gold"}]
execute unless data storage headreg:data root.working_data{reg_count:1} if score #ui_manual headreg.calc matches 1 run tellraw @s [{"text":"","color":"gray"},{"text":"[HeadReg] ","color":"dark_gray"},{"translate":"headreg.ui.updated","fallback":"已更新 %s 的档案","color":"green","with":[{"selector":"@s","color":"white"}]},{"text":"  #","color":"gold"},{"score":{"name":"@s","objective":"headreg.id"},"color":"gold"}]
function headreg:internal/ui_identity
execute if data storage headreg:data root.working_data{reg_count:1} run function headreg:internal/ui_first
execute unless data storage headreg:data root.working_data{reg_count:1} run function headreg:internal/ui_prev
function headreg:internal/session_stats
function headreg:internal/ui_total
function headreg:internal/ui_buttons
