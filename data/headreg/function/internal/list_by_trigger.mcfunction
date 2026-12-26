# 1 只显示本人编号，2 公开名单，-1 关闭自助查询。
scoreboard players operation #lpage headreg.calc = @s headreg.qlist
scoreboard players set @s headreg.qlist 0
scoreboard players enable @s headreg.qlist
scoreboard players set @s hr.list 1
execute if data storage headreg:config {access:"public"} run scoreboard players set @s hr.list 2
execute if data storage headreg:config {access:"admin"} run scoreboard players set @s hr.list -1
execute if score @s hr.list matches -1 run tellraw @s {"translate":"headreg.access.denied","fallback":"没有权限查看这份档案。","color":"yellow"}
execute if score @s hr.list matches 1 run tellraw @s [{"translate":"headreg.access.self","fallback":"你的编号 ","color":"aqua"},{"score":{"name":"@s","objective":"headreg.id"}}]
execute if score @s hr.list matches 2 run function headreg:internal/list_page
