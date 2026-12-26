# 按玩家保留重试状态。初次失败后，最多再试五次。
scoreboard players set #settle_pending headreg.calc 0
scoreboard players add @s hr.tries 1
execute if score @s hr.tries matches 1..5 run scoreboard players set @s hr.delay 20
execute if score @s hr.tries matches 1 run tellraw @s {"translate":"headreg.access.retry","fallback":"暂时读不到你的玩家档案，稍后会自动重试。","color":"yellow"}
execute if score @s hr.tries matches 6.. run scoreboard players set @s hr.delay -1
execute if score @s hr.tries matches 6.. run function headreg:internal/report_fail
