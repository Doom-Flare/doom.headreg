# 每次进入只做一遍完整扫描。没有可复用同伴时不建立缓存。
data remove storage headreg:scan draft
scoreboard players set #pc_self headreg.calc 0
scoreboard players operation #ttl headreg.calc = #tt headreg.calc
scoreboard players operation #ttl headreg.calc -= #k2 headreg.calc
scoreboard players operation #tt2 headreg.calc = #tt headreg.calc
scoreboard players operation #tt2 headreg.calc += #k2 headreg.calc
scoreboard players set #glob headreg.calc 0
scoreboard players set #seen headreg.calc 0
# 同伴扫描按活跃 id 列表走（storage headreg:ids list），#i 是列表下标，从 0 起
function headreg:internal/ids_len
scoreboard players set #i headreg.calc 0
function headreg:internal/scan_peer
data remove storage headreg:scan src
data remove storage headreg:scan cur
scoreboard players operation @s hr.others = #seen headreg.calc
scoreboard players operation @s hr.peers = #glob headreg.calc
execute if data storage headreg:scan draft.ids if score #pc_self headreg.calc matches 1 if score #i headreg.calc = #ln headreg.calc run function headreg:internal/peer_confirm with storage headreg:data root.prev
data remove storage headreg:scan draft
