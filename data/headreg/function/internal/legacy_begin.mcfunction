# 只在首次切换时执行。已有 init 且没有迁移标记的混合档可能已经覆盖，不能猜测归属。
execute unless data storage headreg:meta obj run return 0
execute if data storage headreg:meta legacy_done run return 0
execute if data storage headreg:meta legacy_pending run return 0
data modify storage headreg:meta legacy_pending set value 1b
execute if data storage headreg:meta init run function headreg:internal/legacy_stop
execute if data storage headreg:meta legacy_error run return 0
# 空世界在首位玩家登记前没有计数。非空世界缺计数或计数异常时禁止发号。
execute unless score #init headreg.next = #init headreg.next unless data storage headreg:data root run scoreboard players set #init headreg.next 0
execute unless score #init headreg.next matches 0..2147483646 run function headreg:internal/legacy_stop
execute if data storage headreg:meta legacy_error run return 0

# legacy 已有 id、next、calc、last_seen、test、query、qlist。新版 legacy 还自带游玩统计。
execute unless data storage headreg:meta legacy_time1 run scoreboard objectives add headreg.play minecraft.custom:minecraft.play_time
execute unless data storage headreg:meta legacy_time1 run scoreboard objectives add headreg.join_play dummy
scoreboard objectives add headreg.leave minecraft.custom:minecraft.leave_game
scoreboard objectives add headreg.online dummy
# access1 仅表示旧权限表已建。保留 config.access，共用项由原有 setup_access 兜底。
execute if data storage headreg:meta access1 run scoreboard objectives add hr.seen dummy
execute if data storage headreg:meta access1 run scoreboard objectives add hr.pending dummy
execute if data storage headreg:meta access1 run scoreboard objectives add hr.leave dummy
execute if data storage headreg:meta access1 unless data storage headreg:meta legacy_time1 run scoreboard objectives add hr.play dummy
# 旧 last_seen 是秒。主线首次上线时重新取游戏刻和结算基线，绝不把秒当游戏刻。
scoreboard players reset * headreg.last_seen
execute if data storage headreg:meta legacy_time1 run scoreboard players reset * hr.play
data merge storage headreg:meta {init:1b,obj1:1b,obj2:1b,obj4:1b,obj5:1b,obj6:1b}
data remove storage headreg:meta ids1
