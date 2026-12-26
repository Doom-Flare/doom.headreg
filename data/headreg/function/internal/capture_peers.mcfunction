# 只在待结算且有旧档案时采集一次。读头失败后，不能再拿同伴的新在线刻重算。
scoreboard players operation #tt headreg.calc = @s headreg.last_seen
# 人数旁证：本人 last_seen 与其它已登记玩家是否落在同一时刻（±2 tick）
#   命中 -> global（同一事件，如关服、全服掉线）；未命中 -> personal/solo
scoreboard players operation #sid headreg.calc = @s headreg.id
# 只在本批自动登记、索引完整且有可靠旧刻时尝试复用。手动登记沿用原扫描。
scoreboard players set #pc_use headreg.calc 0
execute if score #auto_reg headreg.calc matches 1 if data storage headreg:meta {ids1:1b} if score @s headreg.last_seen matches 1.. if data storage headreg:data root.prev.name run scoreboard players set #pc_use headreg.calc 1
execute if score #pc_use headreg.calc matches 1 store result storage headreg:scan key.t int 1 run scoreboard players get #tt headreg.calc
execute if score #pc_use headreg.calc matches 1 store result storage headreg:scan key.id int 1 run scoreboard players get #sid headreg.calc
execute if score #pc_use headreg.calc matches 1 if data storage headreg:scan batch run function headreg:internal/peer_lookup with storage headreg:scan key
execute unless score @s hr.peers matches 0.. run function headreg:internal/peer_count
data remove storage headreg:scan key
scoreboard players set #pc_use headreg.calc 0
