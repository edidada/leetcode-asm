# 686. Repeated String Match

设 `la = len(a)`、`lb = len(b)`，至少需要 `rep = ceil(lb / la)` 份 `a` 才能覆盖 `b` 的长度。
由于 `b` 可能起始位置偏移，最多再补一份即可判定：只需要检查 `rep` 份与 `rep + 1` 份两种拼接。

实现上一次性分配 `(rep + 1) * la + 1` 字节，先填 `rep` 份查 `strstr`，命中返回 `rep`；
否则再追加一份、重新以 0 结尾再查，命中返回 `rep + 1`，都不中返回 `-1`。

- 拼接靠 `rep movsb` 复制，避免手写循环。
- 结果只可能是 `rep`、`rep + 1` 或 `-1` 三者之一。