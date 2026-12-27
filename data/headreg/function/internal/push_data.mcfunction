# headreg:internal/push_data —— BBL 式分桶写：working_data -> root.<target_id>.data
# 前置：storage headreg:data root.target_id 与 root.working_data 均已就绪。
# 入桶前剥掉只在注册期内使役的临时字段：皮肤 properties（含 base64 纹理 + 签名）、切窗口用的 value、
# 20 字符 base64 片段 b64、以及无人读取的 uuid。它们合计约占一条记录的 4/5，签名本身还属隐私数据。
data remove storage headreg:data root.working_data.properties
data remove storage headreg:data root.working_data.value
data remove storage headreg:data root.working_data.b64
data remove storage headreg:data root.working_data.uuid
# 即使编号已在列表里，填补空桶或改名也会改变后续玩家的同伴统计。
execute if data storage headreg:scan batch run function headreg:internal/peer_check_name
$execute store success score #written headreg.calc run data modify storage headreg:data root.$(target_id).data set from storage headreg:data root.working_data
# 旧号写回成功后才补发号记录。名单查重可能提前返回，必须在此前完成。
execute if score @s headreg.id > #init headreg.next if score #written headreg.calc matches 1 run function headreg:internal/restore_counter
# 仅自动登记首次尝试且本次扫描或缓存已确认目标编号唯一时，省去名单查重。
$execute if score #auto_reg headreg.calc matches 1 unless score @s hr.tries matches 1.. if score #pc_self headreg.calc matches 1 if score #sid headreg.calc matches $(target_id) if data storage headreg:meta {ids1:1b} run return 0
# 清档期间若重建过列表，旧编号会被跳过。写回档案后按编号查重补入。
$execute if data storage headreg:data root.$(target_id).data run function headreg:internal/ids_add {id:$(target_id)}
