scoreboard players set @s hr.tries 0
scoreboard players set @s hr.delay 0
scoreboard players set @s headreg.online 1
scoreboard players set @s hr.pending 0
scoreboard players reset @s hr.play
scoreboard players reset @s hr.leave
scoreboard players reset @s hr.others
scoreboard players reset @s hr.peers
# 只标记本次成功登记时是否读到纹理，不能据此确认登录身份。
execute store result score @s hr.skin run data get storage headreg:data root.working_data.premium
