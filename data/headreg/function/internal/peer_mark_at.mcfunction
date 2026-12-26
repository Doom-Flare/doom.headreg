# 精确同刻命中后再取真实编号。扫描返回前 src.k 仍指向当前条目，不能将下标当作编号。
$function headreg:internal/peer_mark with storage headreg:ids list[$(k)]
