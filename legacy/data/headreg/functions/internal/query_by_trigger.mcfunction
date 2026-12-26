# 只有显式 public 放开跨玩家查询。-1 拒绝，1 允许。
scoreboard players operation #qid headreg.calc = @s headreg.query
scoreboard players set @s headreg.query 0
scoreboard players enable @s headreg.query
scoreboard players set @s hr.query -1
execute if score #qid headreg.calc = @s headreg.id unless data storage headreg:config {access:"admin"} run scoreboard players set @s hr.query 1
execute if data storage headreg:config {access:"public"} run scoreboard players set @s hr.query 1
execute if score @s hr.query matches -1 run tellraw @s {"translate":"headreg.access.denied","fallback":"没有权限查看这份档案。","color":"yellow"}
execute if score @s hr.query matches 1 run function headreg:api/query_id
