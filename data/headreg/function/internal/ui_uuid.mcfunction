# 仅复制当前玩家的 UUID 字符串。
$tellraw @s [{"text":"","color":"gray"},{"text":"UUID  ","color":"gray"},{"text":"$(uuid_str)","color":"dark_aqua"},{"text":"  ","color":"gray"},{"translate":"headreg.ui.copy","fallback":"[复制 UUID]","color":"aqua","clickEvent":{"action":"copy_to_clipboard","value":"$(uuid_str)"},"click_event":{"action":"copy_to_clipboard","value":"$(uuid_str)"}}]
