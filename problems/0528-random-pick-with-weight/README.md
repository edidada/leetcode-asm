# 528. Random Pick with Weight

结构体 `{ int *pre; int n; unsigned state; }`。

- 建前缀和 `pre[i] = sum(w[0..i])`；
- `pickIndex`：xorshift32 产生随机数，取 `r = state % pre[n-1] + 1`，二分找第一个 `pre[i] >= r`。

复杂度：建表 O(n)，每次 O(log n)。
