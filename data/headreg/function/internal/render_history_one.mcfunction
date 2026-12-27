# 按 ui_history 指定的范围显示本地时间。日期跨天时保留两端的月日。
$data modify storage headreg:tmp ui_in set string storage headreg:data root.$(id).data.history[$(i)].in_str 5
$data modify storage headreg:tmp ui_out set string storage headreg:data root.$(id).data.history[$(i)].out_str 5
$execute store result score #ui_sec headreg.calc run data get storage headreg:data root.$(id).data.history[$(i)].dur_sec
function headreg:internal/ui_duration
tellraw @s [{"text":"","color":"gray"},{"nbt":"ui_in","storage":"headreg:tmp","color":"aqua"},{"text":" → ","color":"gray"},{"nbt":"ui_out","storage":"headreg:tmp","color":"aqua"},{"text":"  ","color":"gray"},{"translate":"headreg.ui.duration","fallback":"%s 小时 %s 分 %s 秒","color":"green","with":[{"score":{"name":"#ui_h","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_m","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_s","objective":"headreg.calc"},"color":"green"}]}]
data remove storage headreg:tmp ui_in
data remove storage headreg:tmp ui_out
