# 即使点击旧消息也重新检查权限。先解锁触发器，非法参数不会阻塞下一次点击。
scoreboard players operation #ui_action headreg.calc = @s headreg.ui
scoreboard players reset @s headreg.ui
scoreboard players enable @s headreg.ui
execute if data storage headreg:config {access:"admin"} run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.access.denied","fallback":"你没有查看权限。","color":"red"}]
execute unless data storage headreg:config {access:"admin"} unless score #ui_action headreg.calc matches 1..2 run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.bad_action","fallback":"请使用档案或在线记录按钮。","color":"yellow"}]
execute unless data storage headreg:config {access:"admin"} if score #ui_action headreg.calc matches 1 run function headreg:internal/ui_profile
execute unless data storage headreg:config {access:"admin"} if score #ui_action headreg.calc matches 2 run function headreg:internal/ui_records
