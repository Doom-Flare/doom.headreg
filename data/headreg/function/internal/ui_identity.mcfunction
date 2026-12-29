# 沿用纹理标记，不能从中推断账号所有权。
execute if data storage headreg:data root.working_data{premium:1b} run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.auth","fallback":"正版识别  ","color":"gray"},{"translate":"headreg.ui.texture","fallback":"已读取皮肤档案，身份未确认","color":"yellow"}]
execute unless data storage headreg:data root.working_data{premium:1b} run tellraw @s [{"text":"","color":"gray"},{"translate":"headreg.ui.auth","fallback":"正版识别  ","color":"gray"},{"translate":"headreg.ui.no_texture","fallback":"未读到皮肤档案，可能是离线模式","color":"yellow"}]
