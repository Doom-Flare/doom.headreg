# 同名兼容旧档和 UUID 变化。改名时必须持有原号且实体 UUID 相同。
scoreboard players set #owner_bad headreg.calc 1
execute if data storage headreg:data root.prev.name run function headreg:internal/legacy_name with storage headreg:data root.prev
execute if score #owner_bad headreg.calc matches 0 run return 1
data remove storage headreg:tmp owner_uuid
execute if data storage headreg:data root.prev.id run data modify storage headreg:tmp owner_uuid set from storage headreg:data root.prev.id
execute if data storage headreg:tmp owner_uuid if data entity @s UUID store success score #owner_bad headreg.calc run data modify storage headreg:tmp owner_uuid set from entity @s UUID
data remove storage headreg:tmp owner_uuid
execute if score #owner_bad headreg.calc matches 0 if data storage headreg:data root.prev.name run scoreboard players set #renamed headreg.calc 1
execute if score #owner_bad headreg.calc matches 0 run return 1
data remove storage headreg:data root.prev
scoreboard players set @s hr.tries 6
scoreboard players set @s hr.delay -1
tellraw @s [{"text":"[HeadReg] ","color":"gray"},{"translate":"headreg.migration.conflict","fallback":"编号冲突，未写入档案。请联系管理员。","color":"red"}]
