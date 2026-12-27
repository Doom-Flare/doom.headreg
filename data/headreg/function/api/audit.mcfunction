execute if data storage headreg:meta legacy_pending run function headreg:internal/legacy_wait
execute if data storage headreg:meta legacy_pending run return 0
# headreg:api/audit —— 自检「我自己这一份档案」的内部一致性，只读、不修数据
# 用法：/function headreg:api/audit（函数级命令，需 OP）
# 覆盖 7 项：history 段数上限 / 末段时间自洽 / 末段不越过上次离开 / exit_kind 枚举 / 结算后 prev_play 存在且非负 / 索引一致 / last_leave_sec 有效
# 输出：通过时一行绿字；失败逐条红字 + 汇总
data remove storage headreg:audit id
execute if score @s headreg.id matches 1.. store result storage headreg:audit id int 1 run scoreboard players get @s headreg.id
execute unless data storage headreg:audit id run tellraw @s [{"translate":"headreg.api.audit.no_profile","fallback":"[headreg] 你还没有档案，暂时无法检查。","color":"red"}]
execute unless data storage headreg:audit id run return 0
function headreg:internal/audit_owner
execute if score #ui_ok headreg.calc matches 0 run scoreboard players set #bad headreg.audit 1
execute if score #ui_ok headreg.calc matches 1 run function headreg:internal/audit_id with storage headreg:audit
