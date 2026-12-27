# 缺少读数时不显示零。不到一秒仍能区分有效的零刻和无记录。
scoreboard players set #ui_ticks headreg.calc -1
execute if data storage headreg:data root.working_data{settled:1b} if data storage headreg:data root.working_data.prev_play run execute store result score #ui_ticks headreg.calc run data get storage headreg:data root.working_data.prev_play
execute if score #ui_ticks headreg.calc matches ..-1 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.previous","fallback":"上次在线  ","color":"gray"},{"translate":"headreg.ui.no_time","fallback":"暂无可结算的记录","color":"dark_gray"}]
execute if score #ui_ticks headreg.calc matches 0..19 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.previous","fallback":"上次在线  ","color":"gray"},{"translate":"headreg.ui.brief","fallback":"不足一秒","color":"green"}]
execute if score #ui_ticks headreg.calc matches 20.. run scoreboard players operation #ui_sec headreg.calc = #ui_ticks headreg.calc
execute if score #ui_ticks headreg.calc matches 20.. run scoreboard players operation #ui_sec headreg.calc /= #k20 headreg.calc
execute if score #ui_ticks headreg.calc matches 20.. run function headreg:internal/ui_duration
execute if score #ui_ticks headreg.calc matches 20.. run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.previous","fallback":"上次在线  ","color":"gray"},{"translate":"headreg.ui.duration","fallback":"%s 小时 %s 分 %s 秒","color":"green","with":[{"score":{"name":"#ui_h","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_m","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_s","objective":"headreg.calc"},"color":"green"}]}]
