# 首位玩家虽然在扫描时跳过了自己，也必须按旧档案名读到同一个 last_seen。
$execute if score $(name) headreg.last_seen = #tt headreg.calc run function headreg:internal/peer_publish with storage headreg:scan key
