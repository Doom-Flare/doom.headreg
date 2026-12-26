# 使用真实档案编号。首次记为 1b，重复时改为 0b，后续再次出现也不能恢复为 1b。
$execute unless data storage headreg:scan draft.ids.i$(id) run return run data modify storage headreg:scan draft.ids.i$(id) set value 1b
$data modify storage headreg:scan draft.ids.i$(id) set value 0b
