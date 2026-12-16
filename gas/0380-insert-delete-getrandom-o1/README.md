# 380. Insert Delete GetRandom O(1)

结构体 `{ int *arr; int *pos; int n; unsigned state; }`：`arr` 存当前元素，`pos[val + 200000]` 存下标（-1 表示不存在）。

- `insert`：已存在返回 false，否则追加到 `arr`；
- `remove`：把末尾元素搬到被删位置并更新 `pos`，再置 -1；
- `getRandom`：xorshift32 取 `rnd % n` 返回 `arr` 中元素。

复杂度：均摊 O(1)。
