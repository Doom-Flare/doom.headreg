# headreg:internal/render_history_one —— 渲染第 #qi 段历史（1 基序号，0 基下标在 #qi0）
# 前置：#qi0 = #qi-1（0..19）；headreg:tmp cur = 该编号的记录
# 后置：一行 tellraw；headreg:tmp seg / fmt 被占用
# 说明：§4 要求 in/out 时刻现算（不存 in_str/out_str）。先把本段拷到 headreg:tmp seg（无宏，
#       只能按 20 个槽位逐条判 #qi0），再渲染进时刻→备份 14 个分量到 #2*→渲染出时刻→拼一行。
data remove storage headreg:tmp seg
execute if score #qi0 headreg.calc matches 0 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[0].in_sec
execute if score #qi0 headreg.calc matches 1 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[1].in_sec
execute if score #qi0 headreg.calc matches 2 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[2].in_sec
execute if score #qi0 headreg.calc matches 3 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[3].in_sec
execute if score #qi0 headreg.calc matches 4 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[4].in_sec
execute if score #qi0 headreg.calc matches 5 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[5].in_sec
execute if score #qi0 headreg.calc matches 6 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[6].in_sec
execute if score #qi0 headreg.calc matches 7 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[7].in_sec
execute if score #qi0 headreg.calc matches 8 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[8].in_sec
execute if score #qi0 headreg.calc matches 9 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[9].in_sec
execute if score #qi0 headreg.calc matches 10 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[10].in_sec
execute if score #qi0 headreg.calc matches 11 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[11].in_sec
execute if score #qi0 headreg.calc matches 12 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[12].in_sec
execute if score #qi0 headreg.calc matches 13 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[13].in_sec
execute if score #qi0 headreg.calc matches 14 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[14].in_sec
execute if score #qi0 headreg.calc matches 15 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[15].in_sec
execute if score #qi0 headreg.calc matches 16 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[16].in_sec
execute if score #qi0 headreg.calc matches 17 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[17].in_sec
execute if score #qi0 headreg.calc matches 18 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[18].in_sec
execute if score #qi0 headreg.calc matches 19 run data modify storage headreg:tmp seg.in_sec set from storage headreg:tmp cur.history[19].in_sec
execute if score #qi0 headreg.calc matches 0 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[0].out_sec
execute if score #qi0 headreg.calc matches 1 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[1].out_sec
execute if score #qi0 headreg.calc matches 2 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[2].out_sec
execute if score #qi0 headreg.calc matches 3 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[3].out_sec
execute if score #qi0 headreg.calc matches 4 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[4].out_sec
execute if score #qi0 headreg.calc matches 5 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[5].out_sec
execute if score #qi0 headreg.calc matches 6 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[6].out_sec
execute if score #qi0 headreg.calc matches 7 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[7].out_sec
execute if score #qi0 headreg.calc matches 8 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[8].out_sec
execute if score #qi0 headreg.calc matches 9 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[9].out_sec
execute if score #qi0 headreg.calc matches 10 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[10].out_sec
execute if score #qi0 headreg.calc matches 11 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[11].out_sec
execute if score #qi0 headreg.calc matches 12 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[12].out_sec
execute if score #qi0 headreg.calc matches 13 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[13].out_sec
execute if score #qi0 headreg.calc matches 14 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[14].out_sec
execute if score #qi0 headreg.calc matches 15 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[15].out_sec
execute if score #qi0 headreg.calc matches 16 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[16].out_sec
execute if score #qi0 headreg.calc matches 17 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[17].out_sec
execute if score #qi0 headreg.calc matches 18 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[18].out_sec
execute if score #qi0 headreg.calc matches 19 run data modify storage headreg:tmp seg.out_sec set from storage headreg:tmp cur.history[19].out_sec
execute if score #qi0 headreg.calc matches 0 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[0].dur_sec
execute if score #qi0 headreg.calc matches 1 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[1].dur_sec
execute if score #qi0 headreg.calc matches 2 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[2].dur_sec
execute if score #qi0 headreg.calc matches 3 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[3].dur_sec
execute if score #qi0 headreg.calc matches 4 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[4].dur_sec
execute if score #qi0 headreg.calc matches 5 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[5].dur_sec
execute if score #qi0 headreg.calc matches 6 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[6].dur_sec
execute if score #qi0 headreg.calc matches 7 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[7].dur_sec
execute if score #qi0 headreg.calc matches 8 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[8].dur_sec
execute if score #qi0 headreg.calc matches 9 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[9].dur_sec
execute if score #qi0 headreg.calc matches 10 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[10].dur_sec
execute if score #qi0 headreg.calc matches 11 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[11].dur_sec
execute if score #qi0 headreg.calc matches 12 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[12].dur_sec
execute if score #qi0 headreg.calc matches 13 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[13].dur_sec
execute if score #qi0 headreg.calc matches 14 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[14].dur_sec
execute if score #qi0 headreg.calc matches 15 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[15].dur_sec
execute if score #qi0 headreg.calc matches 16 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[16].dur_sec
execute if score #qi0 headreg.calc matches 17 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[17].dur_sec
execute if score #qi0 headreg.calc matches 18 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[18].dur_sec
execute if score #qi0 headreg.calc matches 19 run data modify storage headreg:tmp seg.dur_sec set from storage headreg:tmp cur.history[19].dur_sec
execute if score #qi0 headreg.calc matches 0 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[0].exit_kind
execute if score #qi0 headreg.calc matches 1 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[1].exit_kind
execute if score #qi0 headreg.calc matches 2 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[2].exit_kind
execute if score #qi0 headreg.calc matches 3 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[3].exit_kind
execute if score #qi0 headreg.calc matches 4 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[4].exit_kind
execute if score #qi0 headreg.calc matches 5 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[5].exit_kind
execute if score #qi0 headreg.calc matches 6 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[6].exit_kind
execute if score #qi0 headreg.calc matches 7 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[7].exit_kind
execute if score #qi0 headreg.calc matches 8 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[8].exit_kind
execute if score #qi0 headreg.calc matches 9 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[9].exit_kind
execute if score #qi0 headreg.calc matches 10 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[10].exit_kind
execute if score #qi0 headreg.calc matches 11 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[11].exit_kind
execute if score #qi0 headreg.calc matches 12 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[12].exit_kind
execute if score #qi0 headreg.calc matches 13 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[13].exit_kind
execute if score #qi0 headreg.calc matches 14 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[14].exit_kind
execute if score #qi0 headreg.calc matches 15 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[15].exit_kind
execute if score #qi0 headreg.calc matches 16 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[16].exit_kind
execute if score #qi0 headreg.calc matches 17 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[17].exit_kind
execute if score #qi0 headreg.calc matches 18 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[18].exit_kind
execute if score #qi0 headreg.calc matches 19 run data modify storage headreg:tmp seg.exit_kind set from storage headreg:tmp cur.history[19].exit_kind
scoreboard players set #t headreg.calc 0
execute store result score #t headreg.calc run data get storage headreg:tmp seg.in_sec
function headreg:internal/format_time
scoreboard players operation #2ya headreg.calc = #ya headreg.calc
scoreboard players operation #2yb headreg.calc = #yb headreg.calc
scoreboard players operation #2yc headreg.calc = #yc headreg.calc
scoreboard players operation #2yd headreg.calc = #yd headreg.calc
scoreboard players operation #2moh headreg.calc = #moh headreg.calc
scoreboard players operation #2mol headreg.calc = #mol headreg.calc
scoreboard players operation #2dh headreg.calc = #dh headreg.calc
scoreboard players operation #2dl headreg.calc = #dl headreg.calc
scoreboard players operation #2hh headreg.calc = #hh headreg.calc
scoreboard players operation #2hl headreg.calc = #hl headreg.calc
scoreboard players operation #2mih headreg.calc = #mih headreg.calc
scoreboard players operation #2mil headreg.calc = #mil headreg.calc
scoreboard players operation #2sh headreg.calc = #sh headreg.calc
scoreboard players operation #2sl headreg.calc = #sl headreg.calc
scoreboard players set #t headreg.calc 0
execute store result score #t headreg.calc run data get storage headreg:tmp seg.out_sec
function headreg:internal/format_time
scoreboard players set #t headreg.calc 0
scoreboard players set #a_dur headreg.calc 0
execute if score #qi0 headreg.calc matches 0 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[0].dur_sec
execute if score #qi0 headreg.calc matches 1 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[1].dur_sec
execute if score #qi0 headreg.calc matches 2 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[2].dur_sec
execute if score #qi0 headreg.calc matches 3 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[3].dur_sec
execute if score #qi0 headreg.calc matches 4 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[4].dur_sec
execute if score #qi0 headreg.calc matches 5 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[5].dur_sec
execute if score #qi0 headreg.calc matches 6 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[6].dur_sec
execute if score #qi0 headreg.calc matches 7 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[7].dur_sec
execute if score #qi0 headreg.calc matches 8 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[8].dur_sec
execute if score #qi0 headreg.calc matches 9 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[9].dur_sec
execute if score #qi0 headreg.calc matches 10 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[10].dur_sec
execute if score #qi0 headreg.calc matches 11 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[11].dur_sec
execute if score #qi0 headreg.calc matches 12 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[12].dur_sec
execute if score #qi0 headreg.calc matches 13 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[13].dur_sec
execute if score #qi0 headreg.calc matches 14 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[14].dur_sec
execute if score #qi0 headreg.calc matches 15 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[15].dur_sec
execute if score #qi0 headreg.calc matches 16 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[16].dur_sec
execute if score #qi0 headreg.calc matches 17 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[17].dur_sec
execute if score #qi0 headreg.calc matches 18 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[18].dur_sec
execute if score #qi0 headreg.calc matches 19 store result score #a_dur headreg.calc run data get storage headreg:tmp cur.history[19].dur_sec
scoreboard players operation #ui_sec headreg.calc = #a_dur headreg.calc
function headreg:internal/ui_duration
tellraw @s [{"text":"","color":"gray"},{"score":{"name":"#2moh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#2mol","objective":"headreg.calc"},"color":"aqua"},{"text":"-","color":"gray"},{"score":{"name":"#2dh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#2dl","objective":"headreg.calc"},"color":"aqua"},{"text":" ","color":"gray"},{"score":{"name":"#2hh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#2hl","objective":"headreg.calc"},"color":"aqua"},{"text":":","color":"gray"},{"score":{"name":"#2mih","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#2mil","objective":"headreg.calc"},"color":"aqua"},{"text":":","color":"gray"},{"score":{"name":"#2sh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#2sl","objective":"headreg.calc"},"color":"aqua"},{"text":" → ","color":"gray"},{"score":{"name":"#moh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#mol","objective":"headreg.calc"},"color":"aqua"},{"text":"-","color":"gray"},{"score":{"name":"#dh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#dl","objective":"headreg.calc"},"color":"aqua"},{"text":" ","color":"gray"},{"score":{"name":"#hh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#hl","objective":"headreg.calc"},"color":"aqua"},{"text":":","color":"gray"},{"score":{"name":"#mih","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#mil","objective":"headreg.calc"},"color":"aqua"},{"text":":","color":"gray"},{"score":{"name":"#sh","objective":"headreg.calc"},"color":"aqua"},{"score":{"name":"#sl","objective":"headreg.calc"},"color":"aqua"},{"text":"  ","color":"gray"},{"translate":"headreg.ui.duration","fallback":"%s 小时 %s 分 %s 秒","color":"green","with":[{"score":{"name":"#ui_h","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_m","objective":"headreg.calc"},"color":"green"},{"score":{"name":"#ui_s","objective":"headreg.calc"},"color":"green"}]}]
