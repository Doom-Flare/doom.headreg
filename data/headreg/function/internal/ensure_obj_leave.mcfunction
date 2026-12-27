# 进服时保存 leave_game 计分，下次进服时检查增量。玩家退出、被踢或掉线都可能加分。
# 正常关服也可能没有增量。个人统计和世界计分板的保存时机不同。
scoreboard objectives add headreg.join_leave dummy
data modify storage headreg:meta obj3 set value 1b
