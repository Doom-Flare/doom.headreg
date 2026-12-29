# 登记时检查头颅档案里是否有名为 textures 的字段，找到后尝试解析时间戳。
# premium 记录字段是否存在。仅凭该字段无法确认资料来源或登录身份。
scoreboard players set #prem headreg.calc 0
execute if data storage headreg:tmp prof.props[{name:"textures"}] run scoreboard players set #prem headreg.calc 1
data modify storage headreg:tmp prof.premium set value 0b
execute if score #prem headreg.calc matches 1 run data modify storage headreg:tmp prof.premium set value 1b
execute if score #prem headreg.calc matches 1 run function headreg:internal/extract_ts
execute if score #prem headreg.calc matches 0 run scoreboard players set #ts_sec headreg.calc 0
