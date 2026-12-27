# 本次在线从本段起点算起，累计在线取安装统计项以来的游玩刻数。
scoreboard players set #tot headreg.calc 0
execute if score @s headreg.play matches 0.. run scoreboard players operation #tot headreg.calc = @s headreg.play
scoreboard players set #sess headreg.calc 0
execute if score @s headreg.join_play matches 0.. run scoreboard players operation #sess headreg.calc = #tot headreg.calc
execute if score @s headreg.join_play matches 0.. run scoreboard players operation #sess headreg.calc -= @s headreg.join_play
execute if score #sess headreg.calc matches ..-1 run scoreboard players set #sess headreg.calc 0
scoreboard players operation #sess headreg.calc /= #k20 headreg.calc
scoreboard players operation #tot headreg.calc /= #k20 headreg.calc
scoreboard players operation #sm headreg.calc = #sess headreg.calc
scoreboard players operation #sm headreg.calc /= #k60 headreg.calc
scoreboard players operation #ss headreg.calc = #sess headreg.calc
scoreboard players operation #ss headreg.calc %= #k60 headreg.calc
scoreboard players operation #tm headreg.calc = #tot headreg.calc
scoreboard players operation #tm headreg.calc /= #k60 headreg.calc
scoreboard players operation #ts2 headreg.calc = #tot headreg.calc
scoreboard players operation #ts2 headreg.calc %= #k60 headreg.calc
