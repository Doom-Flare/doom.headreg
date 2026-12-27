# 只有显式 public 放开跨玩家查询。-1 拒绝，1 允许。
scoreboard players operation #qid headreg.calc = @s headreg.query
scoreboard players set @s headreg.query 0
scoreboard players enable @s headreg.query
scoreboard players set @s hr.query -1
execute if score #qid headreg.calc = @s headreg.id unless data storage headreg:config {access:"admin"} run scoreboard players set @s hr.query 1
execute if data storage headreg:config {access:"public"} run scoreboard players set @s hr.query 1
execute if score @s hr.query matches -1 run tellraw @s {"translate":"headreg.access.denied","fallback":"你没有查看权限。","color":"yellow"}
execute if score @s hr.query matches 1 unless score #qid headreg.calc = @s headreg.id run execute store result storage headreg:scan qarg.id int 1 run scoreboard players get #qid headreg.calc
execute if score @s hr.query matches 1 unless score #qid headreg.calc = @s headreg.id run function headreg:api/query_id with storage headreg:scan qarg
execute if score @s hr.query matches 1 unless score #qid headreg.calc = @s headreg.id run data remove storage headreg:scan qarg
execute if score @s hr.query matches 1 if score #qid headreg.calc = @s headreg.id run function headreg:internal/ui_profile
