# headreg:internal/report_fail —— 注册链路失败的统一提示
# 前置：@s 为玩家
tellraw @s [{"text":"[headreg] ","color":"dark_gray"},{"translate":"headreg.register.fail_v2","fallback":"登记失败，暂时读不到玩家头颅。请联系管理员检查主世界的 headreg.display 实体。","color":"red"}]
