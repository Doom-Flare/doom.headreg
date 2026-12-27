scoreboard players operation #ui_sec headreg.calc = #ttl headreg.calc
function headreg:internal/ui_duration
tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.total","fallback":"累计在线  ","color":"gray"},{"translate":"headreg.ui.duration","fallback":"%s 小时 %s 分 %s 秒","color":"green","with":[{"score":{"name":"#ui_h","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_m","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_s","objective":"headreg.calc"},"color":"green"}]}]
