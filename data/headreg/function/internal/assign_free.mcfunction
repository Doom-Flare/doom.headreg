# 实档冲突停写。空槽只补计数器，继续探测下一个，不能借给新人。
$execute if data storage headreg:data root.$(id).data run return 0
scoreboard players operation #init headreg.next = #candidate headreg.calc
function headreg:internal/sync_counter
$execute unless data storage headreg:data root.$(id) run scoreboard players operation @s headreg.id = #candidate headreg.calc
execute if score @s headreg.id matches 1.. run return 1
scoreboard players remove #probe headreg.calc 1
execute unless score #probe headreg.calc matches 1.. run return 0
execute unless score #candidate headreg.calc matches ..2147483646 run return 0
scoreboard players add #candidate headreg.calc 1
execute store result storage headreg:scan newid.id int 1 run scoreboard players get #candidate headreg.calc
function headreg:internal/assign_free with storage headreg:scan newid
