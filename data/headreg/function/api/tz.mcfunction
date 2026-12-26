# headreg:api/tz —— 显示当前时区 preset 的状态与本地的「现在」
# 用法：execute as <player> run function headreg:api/tz
# 入口：无（读 storage headreg:config tz）
# 出口：仅 tellraw；#tzb/#off/#tzdst/#tzok 留在 headreg.calc 上供排查
# 说明：时钟未锚定时不能拿 #ts=0 去跑 tz_apply（护栏会把偏移压成 0，显示成假的 0 秒），
#       故先直接读注册表拿基准偏移，只有锚定后才叠夏令时算实际偏移。
function headreg:internal/now_sec
scoreboard players set #tzb headreg.calc 0
scoreboard players set #off headreg.calc 0
scoreboard players set #tzef headreg.calc 0
scoreboard players set #tzdst headreg.calc 0
scoreboard players set #tzok headreg.calc 0
data remove storage headreg:tmp tzp
execute if data storage headreg:config tz run function headreg:internal/tz_probe with storage headreg:config
execute if data storage headreg:tmp tzp run scoreboard players set #tzok headreg.calc 1
execute if data storage headreg:tmp tzp store result score #tzb headreg.calc run data get storage headreg:tmp tzp.b
data remove storage headreg:tmp tzp
execute if score #sec headreg.calc matches 1.. run scoreboard players operation #ts headreg.calc = #sec headreg.calc
execute if score #sec headreg.calc matches 1.. run function headreg:internal/tz_apply
tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.tz.header","fallback":"时区设置","color":"gold"}]
tellraw @s [{"translate":"headreg.tz.current","fallback":"  当前时区 ","color":"gray"},{"nbt":"tz","storage":"headreg:config","color":"white"}]
tellraw @s [{"translate":"headreg.tz.base","fallback":"  标准时差 ","color":"gray"},{"score":{"name":"#tzb","objective":"headreg.calc"},"color":"aqua"},{"translate":"headreg.tz.reg_hit","fallback":" 秒   已识别时区（1 是，0 否） ","color":"gray"},{"score":{"name":"#tzok","objective":"headreg.calc"},"color":"green"},{"translate":"headreg.tz.reg_hint","fallback":"  （可用时区见 headreg:tz 的 lst）","color":"dark_gray"}]
execute if score #tzok headreg.calc matches 0 run tellraw @s [{"translate":"headreg.tz.unknown","fallback":"  无法识别当前时区，暂按 UTC 显示。","color":"red"}]
execute if score #sec headreg.calc matches 1.. run tellraw @s [{"translate":"headreg.tz.offset","fallback":"  当前时差 ","color":"gray"},{"score":{"name":"#off","objective":"headreg.calc"},"color":"aqua"},{"translate":"headreg.tz.dst","fallback":" 秒   夏令时 ","color":"gray"},{"score":{"name":"#tzdst","objective":"headreg.calc"},"color":"yellow"},{"translate":"headreg.tz.dst_hint","fallback":"  （1 表示已启用，0 表示未启用）","color":"dark_gray"}]
execute if score #sec headreg.calc matches 1.. if score #tzdst headreg.calc matches 1 run tellraw @s [{"translate":"headreg.tz.dst_on","fallback":"  已计入夏令时，时差比标准时间多一小时。","color":"green"}]
execute unless score #sec headreg.calc matches 1.. run tellraw @s [{"translate":"headreg.tz.offset_pending","fallback":"  缺少有效时间戳，暂时无法确定当前时差和夏令时状态。","color":"yellow"}]
execute unless score #sec headreg.calc matches 1.. run tellraw @s [{"translate":"headreg.tz.now_pending","fallback":"  还没有可供校时的档案时间。","color":"yellow"}]
execute if score #sec headreg.calc matches 1.. run function headreg:internal/render_date
execute if score #sec headreg.calc matches 1.. run tellraw @s [{"translate":"headreg.tz.now_local","fallback":"  当前时间（所选时区） ","color":"gray"},{"nbt":"date","storage":"headreg:tmp","color":"aqua"}]
execute if score #sec headreg.calc matches 1.. run tellraw @s [{"translate":"headreg.tz.epoch","fallback":"  Unix 时间戳（秒） ","color":"gray"},{"score":{"name":"#sec","objective":"headreg.calc"},"color":"white"},{"translate":"headreg.tz.shifted","fallback":"   加上时差后（秒） ","color":"gray"},{"score":{"name":"#tso","objective":"headreg.calc"},"color":"white"}]
data remove storage headreg:tmp date
data remove storage headreg:tmp tzp
