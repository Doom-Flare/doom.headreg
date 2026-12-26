# 写回前比较旧、新档案名。两者均存在且相同才保留本批结果。
execute unless data storage headreg:data root.prev.name run data remove storage headreg:scan batch
execute unless data storage headreg:data root.working_data.name run data remove storage headreg:scan batch
execute unless data storage headreg:scan batch run return 0
data modify storage headreg:scan old_name set from storage headreg:data root.prev.name
execute store success score #pc_diff headreg.calc run data modify storage headreg:scan old_name set from storage headreg:data root.working_data.name
data remove storage headreg:scan old_name
execute if score #pc_diff headreg.calc matches 1 run data remove storage headreg:scan batch
