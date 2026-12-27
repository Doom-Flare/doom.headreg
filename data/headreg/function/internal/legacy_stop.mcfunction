# 保留 pending，禁止在部分索引上继续操作。不要通过 reload 覆盖事故现场。
data modify storage headreg:meta legacy_error set value 1b
execute if score #rb headreg.calc matches 1..1023 store result storage headreg:meta legacy_error_id int 1 run scoreboard players get #rb headreg.calc
say [HeadReg] Legacy migration stopped. Restore a pre-upgrade backup. Check headreg:meta legacy_error_id.
tellraw @a [{"text":"[HeadReg] ","color":"gray"},{"translate":"headreg.migration.stop","fallback":"旧档案与编号不一致，已暂停登记和查询。请从升级前的备份恢复。","color":"red"}]
