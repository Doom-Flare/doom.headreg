# headreg:internal/snapshot_prev —— 把本人分桶备份到 root.prev（供 register 继承只写一次的字段）
# 前置：root.target_id 已就绪
# 首次登记和清档重登都没有 prev。计数器落后时，只有写入前已存在的编号槽才能证明发过这个号。
$data modify storage headreg:data root.prev set from storage headreg:data root.$(target_id).data
# 未知高号没有可核对的旧档。沿用归属核验的拒绝路径，避免本次写入凭空造出槽位。
$execute if score @s headreg.id > #init headreg.next unless data storage headreg:data root.$(target_id){} run function headreg:internal/legacy_owner
