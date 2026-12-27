# headreg:internal/audit_id —— 对 $(id) 这份档案做 7 项一致性检查
# 入口：storage headreg:audit {id:<数字>}
# 说明：只读；失败项累加到 #bad（objective headreg.audit），不修改被审计的数据
# 注意：1.21.11 里含 $(变量) 的行必须以 $ 开头才会做宏替换，否则原样当字面量执行而静默失败
scoreboard players set #bad headreg.audit 0
scoreboard players set #n headreg.audit 0
scoreboard players set #a headreg.audit -1
scoreboard players set #b headreg.audit -1
scoreboard players set #c headreg.audit -1
scoreboard players set #l headreg.audit -1
$scoreboard players set #id headreg.audit $(id)

# 1) history 最多 10 段
scoreboard players add #n headreg.audit 1
$execute if data storage headreg:data root.$(id).data.history[10] run scoreboard players add #bad headreg.audit 1
$execute if data storage headreg:data root.$(id).data.history[10] run tellraw @s [{"translate":"headreg.audit.err.history_overflow","fallback":"[audit] 在线记录 history 超过 10 段。","color":"red"}]

# 2) 末段自洽：in_sec < out_sec，且 dur_sec == out_sec - in_sec（容差 ±1 秒）
scoreboard players add #n headreg.audit 1
$execute store result score #a headreg.audit run data get storage headreg:data root.$(id).data.history[-1].in_sec
$execute store result score #b headreg.audit run data get storage headreg:data root.$(id).data.history[-1].out_sec
$execute store result score #c headreg.audit run data get storage headreg:data root.$(id).data.history[-1].dur_sec
$execute if data storage headreg:data root.$(id).data.history[0] run function headreg:internal/audit_seg with storage headreg:audit

# 3) 末段 out_sec 不得晚于 last_leave_sec（仅在档案确实有 last_leave_sec 时判定）
scoreboard players add #n headreg.audit 1
$execute store result score #l headreg.audit run data get storage headreg:data root.$(id).data.last_leave_sec
$execute if data storage headreg:data root.$(id).data.last_leave_sec if data storage headreg:data root.$(id).data.history[0] if score #b headreg.audit > #l headreg.audit run scoreboard players add #bad headreg.audit 1
$execute if data storage headreg:data root.$(id).data.last_leave_sec if data storage headreg:data root.$(id).data.history[0] if score #b headreg.audit > #l headreg.audit run tellraw @s [{"translate":"headreg.audit.err.out_after_leave","fallback":"[audit] 最后一段记录的结束时间晚于上次离开时间。","color":"red"}]

# 4) 只对迁移时已确认、当前仍只有时长的旧结算允许缺少分类。每份档案单独核对。
scoreboard players set #duration_only headreg.calc 0
$execute if data storage headreg:meta {legacy_done:1b} if data storage headreg:data root.$(id).data{legacy_duration_only:1b} run function headreg:internal/legacy_duration_check {id:$(id)}
scoreboard players add #n headreg.audit 1
$execute unless score #duration_only headreg.calc matches 1 if data storage headreg:data root.$(id).data{settled:1b} unless data storage headreg:data root.$(id).data{exit_kind:"personal"} unless data storage headreg:data root.$(id).data{exit_kind:"global"} unless data storage headreg:data root.$(id).data{exit_kind:"solo"} run scoreboard players add #bad headreg.audit 1
$execute unless score #duration_only headreg.calc matches 1 if data storage headreg:data root.$(id).data{settled:1b} unless data storage headreg:data root.$(id).data{exit_kind:"personal"} unless data storage headreg:data root.$(id).data{exit_kind:"global"} unless data storage headreg:data root.$(id).data{exit_kind:"solo"} run tellraw @s [{"translate":"headreg.audit.err.exit_kind","fallback":"[audit] 离线分类 exit_kind 无效。","color":"red"}]

# 5) 已结算的时长必须存在且非负。离开计分不参与判断，零刻有效。
scoreboard players add #n headreg.audit 1
$execute if data storage headreg:data root.$(id).data{settled:1b} store success score #au_read headreg.audit store result score #au_play headreg.audit run data get storage headreg:data root.$(id).data.prev_play 1
execute unless score #au_read headreg.audit matches 1 run scoreboard players set #au_play headreg.audit -1
$execute if data storage headreg:data root.$(id).data{settled:1b} unless score #au_play headreg.audit matches 0.. run scoreboard players add #bad headreg.audit 1
$execute if data storage headreg:data root.$(id).data{settled:1b} unless score #au_play headreg.audit matches 0.. run tellraw @s [{"translate":"headreg.audit.err.missing_prev_play","fallback":"[audit] 上次会话已结算，但在线时长 prev_play 缺失或无效。","color":"red"}]

# 6) 索引一致：index[名字] 必须回指同一个 id
scoreboard players add #n headreg.audit 1
$data modify storage headreg:audit look.name set from storage headreg:data root.$(id).data.name
execute if data storage headreg:audit look.name run function headreg:internal/audit_index with storage headreg:audit look
execute unless data storage headreg:audit look.name run scoreboard players add #bad headreg.audit 1
execute unless data storage headreg:audit look.name run tellraw @s [{"translate":"headreg.audit.err.no_name","fallback":"[audit] 档案缺少玩家名 name。","color":"red"}]

# 7) 有纹理字段且已结算时，检查 last_leave_sec 是否为正整数
scoreboard players add #n headreg.audit 1
$execute if data storage headreg:data root.$(id).data{settled:1b,premium:1b} unless score #l headreg.audit matches 1.. run scoreboard players add #bad headreg.audit 1
$execute if data storage headreg:data root.$(id).data{settled:1b,premium:1b} unless score #l headreg.audit matches 1.. run tellraw @s [{"translate":"headreg.audit.err.premium_no_leave","fallback":"[audit] 档案含皮肤纹理，结算后的离开时间 last_leave_sec 缺失或无效。","color":"red"}]

# 汇总
execute if score #bad headreg.audit matches 0 run tellraw @s [{"translate":"headreg.audit.ok.all","fallback":"[audit] 7 项检查通过。没有历史记录时，跳过对应的时间检查。","color":"green"}]
execute unless score #bad headreg.audit matches 0 run tellraw @s [{"translate":"headreg.audit.summary.fail_prefix","fallback":"[audit] 未通过 ","color":"red"},{"score":{"name":"#bad","objective":"headreg.audit"},"color":"red"},{"translate":"headreg.audit.summary.mid","fallback":" 项，共 ","color":"gray"},{"score":{"name":"#n","objective":"headreg.audit"}},{"translate":"headreg.audit.summary.suffix","fallback":" 项","color":"gray"}]
data remove storage headreg:audit look
