# 只向上校正。先保留已发出的编号，再读取头颅，失败重试仍用原号。
scoreboard players set #issued headreg.calc 0
execute if data storage headreg:meta issued store result score #issued headreg.calc run data get storage headreg:meta issued
scoreboard players operation #init headreg.next > #issued headreg.calc
execute if score #init headreg.next > #issued headreg.calc store result storage headreg:meta issued int 1 run scoreboard players get #init headreg.next
