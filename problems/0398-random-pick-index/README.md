# 398. Random Pick Index

结构体 `{ int *nums; int n; unsigned state; }`（创建时拷贝一份数组）。

- `pick(target)`：先数出 target 出现次数 cnt，用 xorshift32 取 `k = rnd % cnt`，再线性扫描返回第 k 个匹配下标；不存在返回 -1。

复杂度：每次 O(n)，额外空间 O(n)。
