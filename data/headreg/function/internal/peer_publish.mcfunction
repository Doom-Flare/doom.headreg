# 首位玩家与接收者在完整名单里都贡献 (1,1)，互换被排除的本人不会改变两个计数。
# 只有完整扫描结束后才发布，个人的失败重试快照独立保存。
execute store result storage headreg:scan draft.seen int 1 run scoreboard players get #seen headreg.calc
execute store result storage headreg:scan draft.hits int 1 run scoreboard players get #glob headreg.calc
$data modify storage headreg:scan batch.t$(t) set from storage headreg:scan draft
