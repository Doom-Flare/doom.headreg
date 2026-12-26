# 只有已触发的零分才需要重新启用，空闲玩家不发送消息。
execute store success score #lzero headreg.calc run scoreboard players enable @s headreg.qlist
execute if score #lzero headreg.calc matches 1 run function headreg:internal/list_by_trigger
