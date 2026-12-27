# 只有两边的字段都存在时，set from 未改变值才表示相等。
scoreboard players set #owner_bad headreg.calc 1
data remove storage headreg:tmp owner
execute if data storage headreg:tmp prev.name run data modify storage headreg:tmp owner set from storage headreg:tmp prev.name
execute if data storage headreg:tmp owner if data storage headreg:tmp prof.name store success score #owner_bad headreg.calc run data modify storage headreg:tmp owner set from storage headreg:tmp prof.name
execute if score #owner_bad headreg.calc matches 1 if data storage headreg:tmp prev.id run data modify storage headreg:tmp owner set from storage headreg:tmp prev.id
execute if score #owner_bad headreg.calc matches 1 if data storage headreg:tmp prev.id if data entity @s UUID store success score #owner_bad headreg.calc run data modify storage headreg:tmp owner set from entity @s UUID
data remove storage headreg:tmp owner
execute if score #owner_bad headreg.calc matches 1 run scoreboard players set #abort headreg.calc 1
execute if score #owner_bad headreg.calc matches 1 run scoreboard players set @s hr.tries 6
execute if score #owner_bad headreg.calc matches 1 run scoreboard players set @s hr.delay -1
execute if score #owner_bad headreg.calc matches 1 run tellraw @s [{"text":"[HeadReg] ","color":"gray"},{"translate":"headreg.migration.conflict","fallback":"编号冲突，未写入档案。请联系管理员。","color":"red"}]
