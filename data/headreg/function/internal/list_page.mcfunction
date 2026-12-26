# 同步完成当前执行者的一页。独立读取长度，避免覆盖跨刻时区刷新使用的 #ln。
scoreboard players set #llen headreg.calc 0
execute if data storage headreg:ids list store result score #llen headreg.calc run data get storage headreg:ids list
execute if score #llen headreg.calc matches 0 run tellraw @s {"translate":"headreg.list.empty","fallback":"暂无登记记录。","color":"gray"}
execute if score #llen headreg.calc matches 0 run return 0

# 先验证页码再乘 20，防止大页码溢出后回到第一页。
scoreboard players operation #lpages headreg.calc = #llen headreg.calc
scoreboard players remove #lpages headreg.calc 1
scoreboard players operation #lpages headreg.calc /= #k20 headreg.calc
scoreboard players add #lpages headreg.calc 1
execute unless score #lpage headreg.calc matches 1.. run scoreboard players set #lpage headreg.calc 0
execute if score #lpage headreg.calc > #lpages headreg.calc run scoreboard players set #lpage headreg.calc 0
execute if score #lpage headreg.calc matches 0 run tellraw @s {"translate":"headreg.list.range","fallback":"页码超出范围，请输入 1 到 %s 之间的整数。","with":[{"score":{"name":"#lpages","objective":"headreg.calc"}}],"color":"yellow"}
execute if score #lpage headreg.calc matches 0 run return 0

# [起点, 终点)，末页直接取总长。清档空位也计入扫描上限。
scoreboard players operation #li headreg.calc = #lpage headreg.calc
scoreboard players remove #li headreg.calc 1
scoreboard players operation #li headreg.calc *= #k20 headreg.calc
scoreboard players operation #lend headreg.calc = #llen headreg.calc
execute if score #lpage headreg.calc < #lpages headreg.calc run scoreboard players operation #lend headreg.calc = #li headreg.calc
execute if score #lpage headreg.calc < #lpages headreg.calc run scoreboard players add #lend headreg.calc 20
tellraw @s [{"translate":"headreg.api.list.header","fallback":"已登记玩家","color":"white"},{"text":"  ","color":"gray"},{"score":{"name":"#lpage","objective":"headreg.calc"},"color":"aqua"},{"text":" / ","color":"gray"},{"score":{"name":"#lpages","objective":"headreg.calc"},"color":"aqua"}]
function headreg:internal/list_scan
execute if score #lpages headreg.calc matches 2.. if data storage headreg:config {access:"public"} run tellraw @s {"translate":"headreg.list.turn","fallback":"查看指定页 /trigger headreg.qlist set <页码>","color":"gray"}
execute if score #lpages headreg.calc matches 2.. unless data storage headreg:config {access:"public"} run tellraw @s {"translate":"headreg.list.op_turn","fallback":"查看第 2 页的示例命令 /function headreg:api/list_page {page:2}","color":"gray"}
