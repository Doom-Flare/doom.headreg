# headreg:internal/audit_id —— 对 #qid 这份档案做 6 项一致性检查
# 前置：#qid ≥ 1；@s = 接收输出的玩家
# 后置：#bad = 失败项数、#n = 检查项数；headreg:tmp cur 已读入；不修改被审计的记录
scoreboard players set #aabort headreg.calc 0
execute if score #aabort headreg.calc matches 0 run scoreboard players operation #cur headreg.rec = #qid headreg.calc
execute if score #aabort headreg.calc matches 0 run function headreg:internal/pull_data
execute if score #aabort headreg.calc matches 0 unless score #hit headreg.rec matches 1 run scoreboard players set #aabort headreg.calc 1
execute if score #aabort headreg.calc matches 1 run tellraw @s [{"translate":"headreg.audit.no_bucket_prefix","fallback":"[headreg] 找不到编号为 ","color":"red"},{"score":{"name":"#qid","objective":"headreg.calc"},"color":"red"},{"translate":"headreg.audit.no_bucket_suffix","fallback":" 的档案。","color":"red"}]

# 1) history 最多 20 段
execute if score #aabort headreg.calc matches 0 run scoreboard players add #au_n headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[20] run scoreboard players add #au_bad headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[20] run tellraw @s [{"translate":"headreg.audit.err.history_overflow","fallback":"[audit] 在线记录 history 超过 20 段。","color":"red"}]

# 2) 段内自洽：dur_sec == out_sec - in_sec（容差 ±1 秒），逐个槽位查
execute if score #aabort headreg.calc matches 0 run scoreboard players add #au_n headreg.calc 1
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 0
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[0] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[1] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 2
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[2] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 3
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[3] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 4
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[4] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 5
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[5] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 6
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[6] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 7
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[7] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 8
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[8] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 9
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[9] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 10
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[10] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 11
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[11] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 12
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[12] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 13
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[13] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 14
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[14] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 15
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[15] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 16
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[16] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 17
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[17] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 18
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[18] run function headreg:internal/audit_seg
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_seg headreg.calc 19
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[19] run function headreg:internal/audit_seg

# 3) 末段 out_sec 不得晚于 last_leave_sec
execute if score #aabort headreg.calc matches 0 run scoreboard players add #au_n headreg.calc 1
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_l headreg.calc 0
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_b headreg.calc 0
execute if score #aabort headreg.calc matches 0 store result score #au_l headreg.calc run data get storage headreg:tmp cur.last_leave_sec
execute if score #aabort headreg.calc matches 0 store result score #au_b headreg.calc run data get storage headreg:tmp cur.history[-1].out_sec
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[0] if data storage headreg:tmp cur.last_leave_sec if score #au_b headreg.calc > #au_l headreg.calc run scoreboard players add #au_bad headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur.history[0] if data storage headreg:tmp cur.last_leave_sec if score #au_b headreg.calc > #au_l headreg.calc run tellraw @s [{"translate":"headreg.audit.err.out_after_leave","fallback":"[audit] 最后一段记录的结束时间晚于上次离开时间。","color":"red"}]

# 4) 无离开时间可以只有时长。有日期必须有分类，已有分类仍需校验枚举。
scoreboard players set #check_kind headreg.calc 0
execute if data storage headreg:tmp cur.last_leave_sec run scoreboard players set #check_kind headreg.calc 1
execute if data storage headreg:tmp cur.exit_kind run scoreboard players set #check_kind headreg.calc 1
execute if score #aabort headreg.calc matches 0 run scoreboard players add #au_n headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur{settled:1b} if score #check_kind headreg.calc matches 1 unless data storage headreg:tmp cur{exit_kind:"personal"} unless data storage headreg:tmp cur{exit_kind:"global"} unless data storage headreg:tmp cur{exit_kind:"solo"} run scoreboard players add #au_bad headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur{settled:1b} if score #check_kind headreg.calc matches 1 unless data storage headreg:tmp cur{exit_kind:"personal"} unless data storage headreg:tmp cur{exit_kind:"global"} unless data storage headreg:tmp cur{exit_kind:"solo"} run tellraw @s [{"translate":"headreg.audit.err.exit_kind","fallback":"[audit] 离线分类 exit_kind 无效。","color":"red"}]

# 5) 已结算的时长必须存在且非负。离开计分不参与判断，零刻有效。
execute if score #aabort headreg.calc matches 0 run scoreboard players add #au_n headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur{settled:1b} store success score #au_read headreg.calc store result score #au_play headreg.calc run data get storage headreg:tmp cur.prev_play 1
execute unless score #au_read headreg.calc matches 1 run scoreboard players set #au_play headreg.calc -1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur{settled:1b} unless score #au_play headreg.calc matches 0.. run scoreboard players add #au_bad headreg.calc 1
execute if score #aabort headreg.calc matches 0 if data storage headreg:tmp cur{settled:1b} unless score #au_play headreg.calc matches 0.. run tellraw @s [{"translate":"headreg.audit.err.missing_prev_play_v2","fallback":"[audit] 上次会话已结算，但在线时长 prev_play 缺失或无效。","color":"red"}]

# 6) ts_sec 必须存在且非负
execute if score #aabort headreg.calc matches 0 run scoreboard players add #au_n headreg.calc 1
execute if score #aabort headreg.calc matches 0 run scoreboard players set #au_tsa headreg.calc -1
execute if score #aabort headreg.calc matches 0 store result score #au_tsa headreg.calc run data get storage headreg:tmp cur.ts_sec
execute if score #aabort headreg.calc matches 0 unless score #au_tsa headreg.calc matches 0.. run scoreboard players add #au_bad headreg.calc 1
execute if score #aabort headreg.calc matches 0 unless score #au_tsa headreg.calc matches 0.. run tellraw @s [{"translate":"headreg.audit.err.ts_sec_invalid","fallback":"[audit] 时间戳 ts_sec 缺失或小于零。","color":"red"}]

# 汇总
execute if score #aabort headreg.calc matches 0 if score #au_bad headreg.calc matches 0 run tellraw @s [{"text":"[audit] ✓ ","color":"green"},{"score":{"name":"#au_n","objective":"headreg.calc"},"color":"green"},{"translate":"headreg.audit.summary.all_ok_suffix","fallback":" 项检查通过","color":"green"}]
execute if score #aabort headreg.calc matches 0 unless score #au_bad headreg.calc matches 0 run tellraw @s [{"translate":"headreg.audit.summary.fail_prefix","fallback":"[audit] 未通过 ","color":"red"},{"score":{"name":"#au_bad","objective":"headreg.calc"},"color":"red"},{"translate":"headreg.audit.summary.mid","fallback":" 项，共 ","color":"gray"},{"score":{"name":"#au_n","objective":"headreg.calc"}},{"translate":"headreg.audit.summary.suffix","fallback":" 项","color":"gray"}]
