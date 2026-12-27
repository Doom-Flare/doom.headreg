# 仅由 push_data 在旧槽核验及写回成功后调用，保留可能更大的 issued。
scoreboard players operation #init headreg.next > @s headreg.id
function headreg:internal/sync_counter
