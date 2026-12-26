# headreg:internal/query_dispatch —— 处理玩家自助的 /trigger
# 处理正负页码后归零。显式 set 0 会锁住 trigger，每 20 刻检查一次。
execute as @a[scores={headreg.query=1..}] run function headreg:internal/query_by_trigger
execute as @a[scores={headreg.qlist=1..}] run function headreg:internal/list_by_trigger
execute as @a[scores={headreg.qlist=..-1}] run function headreg:internal/list_by_trigger
scoreboard players operation #lpoll headreg.calc = #gt headreg.calc
scoreboard players operation #lpoll headreg.calc %= #k20 headreg.calc
execute if score #lpoll headreg.calc matches 0 as @a[scores={headreg.qlist=0}] run function headreg:internal/list_zero
