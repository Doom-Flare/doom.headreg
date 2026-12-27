execute if data storage headreg:meta legacy_error run tellraw @s [{"text":"[HeadReg] ","color":"gray"},{"translate":"headreg.migration.stop","fallback":"旧档案与编号不一致，已暂停登记和查询。请从升级前的备份恢复。","color":"red"}]
execute unless data storage headreg:meta legacy_error run tellraw @s [{"text":"[HeadReg] ","color":"gray"},{"translate":"headreg.migration.wait","fallback":"正在核对旧档案，请稍后再试。","color":"yellow"}]
