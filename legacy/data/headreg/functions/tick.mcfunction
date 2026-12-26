# 观察在线状态与档案最后在线刻分开。重试和放弃期间冻结旧会话。
execute store result score #gt headreg.calc run time query gametime
scoreboard players operation #gtm1 headreg.calc = #gt headreg.calc
scoreboard players remove #gtm1 headreg.calc 1
scoreboard players remove @a[scores={hr.delay=1..}] hr.delay 1
execute as @a unless score @s headreg.seen_tick = #gtm1 headreg.calc run function headreg:internal/on_join
execute as @a[scores={hr.delay=0,hr.tries=1..5}] run function headreg:api/register
execute as @a run scoreboard players operation @s headreg.seen_tick = #gt headreg.calc
function headreg:internal/now_sec
execute as @a unless score @s hr.tries matches 1.. if score #now headreg.calc matches 1.. run scoreboard players operation @s headreg.last_seen = #now headreg.calc
function headreg:internal/query_dispatch
