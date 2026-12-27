# 旧版不存 UUID，必须先核对离线记分。已写入的相同映射允许重放。
execute if score #rb headreg.calc > #init headreg.next run return 0
$execute unless score $(name) headreg.id = #rb headreg.calc run return 0
scoreboard players set #mapped headreg.calc -1
$execute if data storage headreg:index $(name) store result score #mapped headreg.calc run data get storage headreg:index $(name)
execute unless score #mapped headreg.calc matches -1 unless score #mapped headreg.calc = #rb headreg.calc run return 0
$execute store result storage headreg:index $(name) int 1 run scoreboard players get #rb headreg.calc
$execute store result score #mapped headreg.calc run data get storage headreg:index $(name)
execute if score #mapped headreg.calc = #rb headreg.calc run scoreboard players set #legacy_ok headreg.calc 1
