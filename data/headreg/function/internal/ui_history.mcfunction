# #ui_short=1 显示最近三段，0 显示全部，沿用原来的升序遍历。
scoreboard players set #qlen headreg.calc 0
execute if data storage headreg:data root.working_data.history run execute store result score #qlen headreg.calc run data get storage headreg:data root.working_data.history
execute if score #qlen headreg.calc matches 21.. run scoreboard players set #qlen headreg.calc 20
execute if score #qlen headreg.calc matches 0 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.empty","fallback":"暂无完整记录。会话满一秒且有日期时才会收录。","color":"white"}]
scoreboard players set #qi headreg.calc 1
execute if score #ui_short headreg.calc matches 1 if score #qlen headreg.calc matches 4.. run scoreboard players operation #qi headreg.calc = #qlen headreg.calc
execute if score #ui_short headreg.calc matches 1 if score #qlen headreg.calc matches 4.. run scoreboard players remove #qi headreg.calc 2
execute if score #qi headreg.calc matches 2.. run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.recent","fallback":"最近三段在线记录","color":"gold"},{"text":"  ","color":"gray"},{"nbt":"tz","storage":"headreg:config","color":"dark_gray"}]
execute if score #qi headreg.calc matches 1 if score #qlen headreg.calc matches 1.. run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.full","fallback":"在线记录共 %s 段（最多 20 段）","color":"gold","with":[{"score":{"name":"#qlen","objective":"headreg.calc"},"color":"white"}]},{"text":"  ","color":"gray"},{"nbt":"tz","storage":"headreg:config","color":"dark_gray"}]
# 只重算本页的时间串，保留原来的时区规则。
scoreboard players operation #ui_start headreg.calc = #qi headreg.calc
scoreboard players operation #tzlen headreg.calc = #qlen headreg.calc
execute if score #qlen headreg.calc matches 1.. store result storage headreg:scan adisp.id int 1 run scoreboard players get #qid headreg.calc
execute if score #qlen headreg.calc matches 1.. run function headreg:internal/tz_render_hist with storage headreg:scan adisp
scoreboard players operation #qi headreg.calc = #ui_start headreg.calc
execute if score #qlen headreg.calc matches 1.. run function headreg:internal/render_history
