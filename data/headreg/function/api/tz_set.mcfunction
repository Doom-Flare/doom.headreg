execute if data storage headreg:meta legacy_pending run function headreg:internal/legacy_wait
execute if data storage headreg:meta legacy_pending run return 0
# headreg:api/tz_set —— 切换时区 preset，并把全表旧记录一起重渲染
# 用法：/function headreg:api/tz_set {tz:"shanghai"}
# 入口：宏参数 $(tz) = preset 名字（见 storage headreg:tz lst）
# 出口：storage headreg:config tz = 新名字（未注册的名字不写入）；
#       headreg:data 下所有显示串按新时区重算；tellraw 回显新状态
# 说明：先把名字校验一遍再写 config —— 写错名字会把整表显示退回 UTC，属于不该静默发生的事。
$execute unless data storage headreg:tz p.$(tz) run tellraw @s [{"text":"","color":"gray"},{"text":"[HeadReg] ","color":"dark_gray"},{"translate":"headreg.ui.zone_unknown","fallback":"找不到时区 %s，已保留原设置。","color":"red","with":[{"text":"$(tz)","color":"white"}]}]
$execute unless data storage headreg:tz p.$(tz) run return 0
$data modify storage headreg:config tz set value "$(tz)"
tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.tz.switched","fallback":"时区已切换为 ","color":"gold"},{"nbt":"tz","storage":"headreg:config","color":"white"}]
function headreg:internal/tz_refresh_all
tellraw @s [{"translate":"headreg.tz.switched_hint","fallback":"  正在逐条更新旧档案的显示时间，请稍后再查。","color":"green"}]
function headreg:api/tz
