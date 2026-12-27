# 输入 #ui_sec 为整秒，输出小时、分、秒，不改结算计分。
scoreboard players operation #ui_h headreg.calc = #ui_sec headreg.calc
scoreboard players operation #ui_h headreg.calc /= #k3600 headreg.calc
scoreboard players operation #ui_m headreg.calc = #ui_sec headreg.calc
scoreboard players operation #ui_m headreg.calc /= #k60 headreg.calc
scoreboard players operation #ui_m headreg.calc %= #k60 headreg.calc
scoreboard players operation #ui_s headreg.calc = #ui_sec headreg.calc
scoreboard players operation #ui_s headreg.calc %= #k60 headreg.calc
