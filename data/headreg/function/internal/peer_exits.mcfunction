# 当前名单条目已计入 #seen。先查最近一次，只有它比窗口更新时才复制更早的离线刻。
$execute store success score #px_ok headreg.calc store result score #px headreg.calc run data get storage headreg:data root.$(id).data.last_exit_tick
execute unless score #px_ok headreg.calc matches 1 run return 0
execute if score #px headreg.calc < #ttl headreg.calc run return 0
execute if score #px headreg.calc <= #tt2 headreg.calc run scoreboard players add #glob headreg.calc 1
execute if score #px headreg.calc <= #tt2 headreg.calc run return 0
$data modify storage headreg:scan cur.older set from storage headreg:data root.$(id).data.older_exit_ticks
execute if data storage headreg:scan cur.older[0] unless data storage headreg:scan cur.older[9] run function headreg:internal/peer_older
