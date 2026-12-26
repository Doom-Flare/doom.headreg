scoreboard players set @s hr.pending 0
execute if score @s headreg.online matches 1 run scoreboard players set @s hr.pending 1
scoreboard players set @s hr.play 0
scoreboard players set @s hr.leave 0
scoreboard players operation @s hr.play = @s headreg.play
scoreboard players operation @s hr.leave = @s headreg.leave
