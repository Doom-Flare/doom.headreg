tellraw @s [{"text":"","color":"gray"},{"text":"[HeadReg] ","color":"dark_gray"},{"text":"#","color":"gold"},{"score":{"name":"#qid","objective":"headreg.calc"},"color":"gold"},{"text":"  ","color":"gray"},{"nbt":"cur.name","storage":"headreg:tmp","color":"white"}]
function headreg:internal/ui_identity
tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.count","fallback":"登记次数  ","color":"gray"},{"nbt":"cur.reg_count","storage":"headreg:tmp","color":"white"}]
function headreg:internal/ui_first
function headreg:internal/ui_prev
scoreboard players set #ui_short headreg.calc 0
function headreg:internal/ui_history
