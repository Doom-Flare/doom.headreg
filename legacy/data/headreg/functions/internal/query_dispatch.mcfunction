# headreg:internal/query_dispatch —— 处理玩家自助的 /trigger
# 应由 tick 每 tick 调用一次（legacy 没有自带 tick，由外层调度；没有分数的玩家不会被选中，常态零成本）
# 选择器一律用 1..：处理完把分数置 0，既不会重放，也不必 reset
execute as @a[scores={headreg.query=1..}] run function headreg:internal/query_by_trigger
execute as @a[scores={headreg.qlist=1..}] run function headreg:internal/list_by_trigger

execute as @a[scores={headreg.ui=1..}] run function headreg:internal/ui_trigger
execute as @a[scores={headreg.ui=..-1}] run function headreg:internal/ui_trigger
scoreboard players operation #lpoll headreg.calc = #gt headreg.calc
scoreboard players operation #lpoll headreg.calc %= #k20 headreg.calc
execute if score #lpoll headreg.calc matches 0 run scoreboard players enable @a[scores={headreg.ui=0}] headreg.ui
