# headreg:internal/ids_rebuild_add —— 单个 id 探桶并登记（宏 $(id)，由 ids_rebuild_scan 逐条调用）
# 入口：storage headreg:scan rbk.id；出口：桶存在则 headreg:ids list +{id:<id>}
# 空槽仍有主人。只提高计数器，不建名字索引，也不写入名单。
$execute if data storage headreg:data root.$(id) unless data storage headreg:data root.$(id).data if score #rb headreg.calc > #init headreg.next run scoreboard players operation #init headreg.next = #rb headreg.calc
$execute unless data storage headreg:data root.$(id).data run return 0
# 用离线计分核对旧档的姓名和编号。缺名或宏未能执行也不能宣告成功。
execute if data storage headreg:meta legacy_pending run scoreboard players set #legacy_ok headreg.calc 0
$execute if data storage headreg:meta legacy_pending if data storage headreg:data root.$(id).data.name run function headreg:internal/legacy_index with storage headreg:data root.$(id).data
execute if data storage headreg:meta legacy_pending unless score #legacy_ok headreg.calc matches 1 run function headreg:internal/legacy_stop
execute if data storage headreg:meta legacy_error run return 0
# 只在首次迁移、姓名和编号核对成功后标记旧结算。普通名单重建不补标记。
execute if data storage headreg:meta legacy_pending run scoreboard players set #duration_only headreg.calc 0
$execute if data storage headreg:meta legacy_pending if score #legacy_ok headreg.calc matches 1 unless data storage headreg:data root.$(id).data.first_tick run function headreg:internal/legacy_duration_check {id:$(id)}
$execute if data storage headreg:meta legacy_pending if score #duration_only headreg.calc matches 1 run data modify storage headreg:data root.$(id).data.legacy_duration_only set value 1b
function headreg:internal/ids_add with storage headreg:scan rbk
