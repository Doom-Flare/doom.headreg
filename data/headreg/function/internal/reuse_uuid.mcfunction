# 只核对临时副本。先排除旧编号缺损或变化，不能仅凭名字或档案编号复用。
data modify storage headreg:tmp uuid_check set value {}
# data get 对数字直接返回数值。先取文本再量长度，不能把整数 36 当成 36 字符。
data modify storage headreg:tmp uuid_check.uuid_str set string storage headreg:data root.prev.uuid_str
execute unless data storage headreg:tmp uuid_check.uuid_str run return 0
execute store result score #uuid_len headreg.calc run data get storage headreg:tmp uuid_check.uuid_str
execute unless score #uuid_len headreg.calc matches 36 run return 0
data modify storage headreg:tmp uuid_check.id set from storage headreg:data root.prev.id
execute store success score #uuid_diff headreg.calc run data modify storage headreg:tmp uuid_check.id set from storage headreg:data root.working_data.id
execute if score #uuid_diff headreg.calc matches 1 run return 0
# 不接受选择器。只把旧字符串传给只读的实体来源参数，无法解析时回退。
data modify storage headreg:tmp uuid_check.first set string storage headreg:data root.prev.uuid_str 0 1
execute if data storage headreg:tmp uuid_check{first:"@"} run return 0
execute if data storage headreg:tmp uuid_check{first:" "} run return 0
function headreg:internal/uuid_source with storage headreg:tmp uuid_check
# 未解析到实体、宏参数无效或 UUID 不匹配时，live 都不存在。
execute unless data storage headreg:tmp uuid_check.live run return 0
execute store success score #uuid_ok headreg.calc run data modify storage headreg:data root.working_data.uuid_str set from storage headreg:data root.prev.uuid_str
