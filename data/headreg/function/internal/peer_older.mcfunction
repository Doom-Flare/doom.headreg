# 只消费当前条目的临时副本。遇到首个命中或早于窗口的刻立即结束，最多读取九次。
execute store success score #px_ok headreg.calc store result score #px headreg.calc run data get storage headreg:scan cur.older[0]
execute unless score #px_ok headreg.calc matches 1 run return 0
execute if score #px headreg.calc < #ttl headreg.calc run return 0
execute if score #px headreg.calc <= #tt2 headreg.calc run scoreboard players add #glob headreg.calc 1
execute if score #px headreg.calc <= #tt2 headreg.calc run return 0
data remove storage headreg:scan cur.older[0]
execute if data storage headreg:scan cur.older[0] run function headreg:internal/peer_older
