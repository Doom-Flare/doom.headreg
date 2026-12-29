# headreg:internal/snapshot_first —— 落「初次档案」快照（只在从未记录过时调用）
# 首次登记保存的是当时读到的头颅档案时间。
# 档案可能来自缓存，时间可能早于玩家实际进服的时间。
# 前置：root.working_data.ts_ms / .ts_sec / .date_str 已算好
data modify storage headreg:data root.working_data.first_ts_ms set from storage headreg:data root.working_data.ts_ms
data modify storage headreg:data root.working_data.first_ts_sec set from storage headreg:data root.working_data.ts_sec
data modify storage headreg:data root.working_data.first_date_str set from storage headreg:data root.working_data.date_str
execute store result storage headreg:data root.working_data.first_tick long 1 run time query gametime
