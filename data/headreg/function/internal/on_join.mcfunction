scoreboard players enable @s headreg.ui
scoreboard players enable @s headreg.query
scoreboard players enable @s headreg.qlist
scoreboard players set @s hr.tries 0
scoreboard players set @s hr.delay 0
# 原会话待结算时只拍一次快照，保留真实进服时刻的统计基线。
execute unless score @s hr.pending matches 1 run function headreg:internal/capture_join
function headreg:api/register
