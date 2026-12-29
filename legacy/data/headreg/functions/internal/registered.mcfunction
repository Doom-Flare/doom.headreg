# 只有档案写回成功才推进起点。无快照的在线补登保留原起点。
execute if score @s hr.play matches 0.. run scoreboard players operation @s headreg.join_play = @s hr.play
execute unless score @s hr.play matches 0.. unless data storage headreg:tmp prev run scoreboard players reset @s headreg.join_play
execute unless score @s headreg.join_play matches 0.. run scoreboard players operation @s headreg.join_play = @s headreg.play
scoreboard players reset @s hr.play
scoreboard players operation @s headreg.last_seen = #now headreg.calc
scoreboard players set @s hr.tries 0
scoreboard players set @s hr.delay 0
# 只标记本次成功登记时是否读到纹理，不能据此确认登录身份。
execute store result score @s hr.skin run data get storage headreg:tmp cur.premium
