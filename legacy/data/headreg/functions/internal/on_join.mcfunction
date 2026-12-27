scoreboard players enable @s headreg.ui
scoreboard players enable @s headreg.query
scoreboard players enable @s headreg.qlist
scoreboard players set @s hr.tries 0
scoreboard players set @s hr.delay 0
# hr.play 存在表示这次进服还未成功登记。零刻也是有效快照。
scoreboard players add @s headreg.play 0
execute unless score @s hr.play matches 0.. run scoreboard players operation @s hr.play = @s headreg.play
function headreg:api/register
