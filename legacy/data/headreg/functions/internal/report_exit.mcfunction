# 只比较已结算的记录。旧档可能带有固定的 prev_clean:1b，不能用它判断离开原因。
tellraw @s {"translate":"headreg.leave.legacy","fallback":"  此版本不记录离开次数。上段时长按保存的游玩刻数计算，存档回退会影响结果。","color":"gray"}
execute unless data storage headreg:tmp cur.exit_kind run tellraw @s {"translate":"headreg.compare.no_time","fallback":"  缺少时间记录，无法比较最后在线时间。","color":"dark_gray"}
execute if data storage headreg:tmp cur{exit_kind:"global"} run tellraw @s {"translate":"headreg.compare.recent","fallback":"  最近结算的记录中，有其他玩家的最后在线时间与本次相差不超过 2 秒。","color":"aqua"}
execute if data storage headreg:tmp cur{exit_kind:"personal"} run tellraw @s {"translate":"headreg.compare.no_recent","fallback":"  最近结算的记录中，未找到其他玩家在相差 2 秒以内的在线记录。","color":"aqua"}
execute if data storage headreg:tmp cur{exit_kind:"solo"} run tellraw @s {"translate":"headreg.compare.solo","fallback":"  没有其他玩家的记录可供比较。","color":"aqua"}
