# headreg:internal/list_scan —— 按活跃 id 列表逐个渲染已存在的分桶
# 入口：#li（0 起 = 列表下标），上限 #lend（当前页终点，不包含）
# 列表元素是复合 {id:N}，先把下标翻成真实 id（#cid / scan idat.id），故 tellraw 显示的仍是 #1001 这类编号。
execute if score #li headreg.calc >= #lend headreg.calc run return run data remove storage headreg:scan larg
execute store result storage headreg:scan larg.k int 1 run scoreboard players get #li headreg.calc
function headreg:internal/ids_at with storage headreg:scan larg
data modify storage headreg:scan larg.i set from storage headreg:scan idat.id
function headreg:internal/list_one with storage headreg:scan larg
scoreboard players add #li headreg.calc 1
function headreg:internal/list_scan
