# 没有独立发号记录的旧主线存档可能仍有连续空槽。每次最多探测 32 个。
function headreg:internal/sync_counter
scoreboard players set #probe headreg.calc 32
execute unless score #init headreg.next matches 0..2147483646 run return 0
scoreboard players operation #candidate headreg.calc = #init headreg.next
scoreboard players add #candidate headreg.calc 1
execute store result storage headreg:scan newid.id int 1 run scoreboard players get #candidate headreg.calc
function headreg:internal/assign_free with storage headreg:scan newid
data remove storage headreg:scan newid
