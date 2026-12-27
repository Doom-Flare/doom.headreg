# 观察在线状态与档案最后在线刻分开。重试和放弃期间冻结旧会话。
execute store result score #gt headreg.calc run time query gametime
scoreboard players operation #gtm1 headreg.calc = #gt headreg.calc
scoreboard players remove #gtm1 headreg.calc 1
# 迁移期间只续记从上一刻连续在线的玩家。新到者保留首次进服状态，完成后再登记。
execute if data storage headreg:meta legacy_pending as @a if score @s hr.seen = #gtm1 headreg.calc run scoreboard players operation @s hr.seen = #gt headreg.calc
execute if data storage headreg:meta legacy_pending run return 0
execute as @a[scores={headreg.online=1}] unless score @s hr.seen matches 0.. run scoreboard players operation @s hr.seen = @s headreg.last_seen
scoreboard players remove @a[scores={hr.delay=1..}] hr.delay 1
# 同刻自动登记与重试都读旧 last_seen，整批结束后统一更新成功者。
data remove storage headreg:scan batch
scoreboard players set #auto_reg headreg.calc 1
execute as @a unless score @s hr.seen = #gtm1 headreg.calc run function headreg:internal/on_join
execute as @a[scores={hr.delay=0,hr.tries=1..5}] run function headreg:api/register
scoreboard players set #auto_reg headreg.calc 0
data remove storage headreg:scan batch
execute as @a run scoreboard players operation @s hr.seen = #gt headreg.calc
execute as @a[scores={headreg.online=1}] unless score @s hr.tries matches 1.. run scoreboard players operation @s headreg.last_seen = #gt headreg.calc
function headreg:internal/query_dispatch
