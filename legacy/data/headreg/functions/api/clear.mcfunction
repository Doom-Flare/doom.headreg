# headreg:api/clear —— 清掉执行者自己的记录（便于同一玩家重复测试）
# 用法：execute as <player> run function headreg:api/clear
# 前置：@s 为玩家；load 已建表
# 后置：root.<id>.data 被移除；headreg.id 保留 —— 重复注册仍落回同一编号，
#       这样反复测试不会让分桶无限膨胀。
scoreboard players set #xabort headreg.calc 0
execute unless score @s headreg.id matches 1.. run scoreboard players set #xabort headreg.calc 1
execute if score #xabort headreg.calc matches 1 run tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.api.clear.none","fallback":"你还没有档案。","color":"yellow"}]
scoreboard players set #ui_direct headreg.calc 0
execute if score #xabort headreg.calc matches 0 run function headreg:internal/ui_read
execute unless score #ui_ok headreg.calc matches 1 run scoreboard players set #xabort headreg.calc 1
execute if score #xabort headreg.calc matches 0 run scoreboard players operation #cur headreg.rec = @s headreg.id
execute if score #xabort headreg.calc matches 0 run function headreg:internal/del_data
# 切断旧会话和未完成的登记，保留累计游玩统计与编号。
execute if score #xabort headreg.calc matches 0 run scoreboard players reset @s headreg.join_play
execute if score #xabort headreg.calc matches 0 run scoreboard players reset @s headreg.last_seen
execute if score #xabort headreg.calc matches 0 run scoreboard players reset @s hr.play
execute if score #xabort headreg.calc matches 0 run scoreboard players reset @s hr.skin
execute if score #xabort headreg.calc matches 0 run scoreboard players set @s hr.tries 0
execute if score #xabort headreg.calc matches 0 run scoreboard players set @s hr.delay 0
execute if score #xabort headreg.calc matches 0 run tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.api.clear.done_v2","fallback":"档案已清除。下次登记仍用原编号。","color":"green"}]
data remove storage headreg:tmp cur
