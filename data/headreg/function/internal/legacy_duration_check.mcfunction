# 调用方已将 #duration_only 置零。迁移和审计都要求旧版结算完整，且没有离线分类或主线结算依据。
$execute unless data storage headreg:data root.$(id).data{settled:1b} run return 0
$execute unless data storage headreg:data root.$(id).data.first_sec run return 0
$execute if data storage headreg:data root.$(id).data.exit_kind run return 0
$execute if data storage headreg:data root.$(id).data.last_leave_sec run return 0
$execute if data storage headreg:data root.$(id).data.last_exit_tick run return 0
$execute if data storage headreg:data root.$(id).data.older_exit_ticks run return 0
$execute if data storage headreg:data root.$(id).data.prev_leave run return 0
$execute if data storage headreg:data root.$(id).data.prev_clean run return 0
$execute if data storage headreg:data root.$(id).data.exit_seen run return 0
$execute if data storage headreg:data root.$(id).data.exit_peers run return 0
# 缩放参数要求数值类型。零刻有效，缺失、非数值和负数都不能获得豁免。
$execute store success score #duration_only headreg.calc store result score #legacy_play headreg.calc run data get storage headreg:data root.$(id).data.prev_play 1
execute unless score #legacy_play headreg.calc matches 0.. run scoreboard players set #duration_only headreg.calc 0
