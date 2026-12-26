# 本人每出现一次都要累加，只有恰好一次才能确认编号唯一。调用方不读取返回值。
$execute if score #sid headreg.calc matches $(id) run return run scoreboard players add #pc_self headreg.calc 1
data remove storage headreg:scan cur
$data modify storage headreg:scan cur.name set from storage headreg:data root.$(id).data.name
execute unless data storage headreg:scan cur.name run return 0
scoreboard players add #seen headreg.calc 1
scoreboard players set #other headreg.calc -1
function headreg:internal/scan_peer_get with storage headreg:scan cur
# 读不到（-1）说明此人从未有过 last_seen，跳过
execute if score #other headreg.calc matches -1 run return 0
execute if score #other headreg.calc < #ttl headreg.calc run return 0
# 仅在线刻已越过窗口时查历史。历史命中只计人数，不生成同刻缓存标记。
$execute if score #other headreg.calc > #tt2 headreg.calc run function headreg:internal/peer_exits {id:$(id)}
execute if score #other headreg.calc > #tt2 headreg.calc run return 0
scoreboard players add #glob headreg.calc 1
# ±2 刻按条目计数，精确同刻且允许缓存时才展开标记命令。
execute unless score #pc_use headreg.calc matches 1 run return 0
execute unless score #other headreg.calc = #tt headreg.calc run return 0
function headreg:internal/peer_mark_at with storage headreg:scan src
