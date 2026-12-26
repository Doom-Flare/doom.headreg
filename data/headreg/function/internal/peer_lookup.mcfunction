# 只有扫描中以同一旧刻命中且只出现一次的编号可复用。±2 刻只用于统计。
$execute unless data storage headreg:scan batch.t$(t).ids{i$(id):1b} run return 0
$execute store result score @s hr.others run data get storage headreg:scan batch.t$(t).seen
$execute store result score @s hr.peers run data get storage headreg:scan batch.t$(t).hits
# 命中条件已确认本人的编号在这批名单里恰好出现一次。
scoreboard players set #pc_self headreg.calc 1
