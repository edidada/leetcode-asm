# 900. RLE Iterator

结构体 `{ int *enc; int len; int idx; int rem; }`，`idx` 指向当前 count 的下标（偶数步长），`rem` 是当前段剩余次数。

- `next(n)`：若 `rem >= n` 直接扣减并返回对应值；否则跳过当前段（`n -= rem`，`idx += 2`）继续；越过末尾返回 -1。

复杂度：均摊 O(1)。
