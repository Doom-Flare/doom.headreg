execute if data storage headreg:meta legacy_pending run function headreg:internal/legacy_wait
execute if data storage headreg:meta legacy_pending run return 0
# 管理员按页查询，例如 /function headreg:api/list_page {page:2}。
$scoreboard players set #lpage headreg.calc $(page)
function headreg:internal/list_page
