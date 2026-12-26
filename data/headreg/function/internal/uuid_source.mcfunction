# 实体根标签的 UUID 必须与新旧档案已核对的四整数数组相同，才写入 live。
$data modify storage headreg:tmp uuid_check.live set from entity $(uuid_str) {UUID:$(id)}.UUID
