# 668. Kth Smallest Number in Multiplication Table

乘法表 `i*j`（`1<=i<=m`，`1<=j<=n`）里第 `k` 小的数具有单调性：数值 `v` 越大，"不超过 `v` 的格子数"越多。

`count(v) = sum_{i=1..m} min(n, v/i)`，可 `O(m)` 求。在 `[1, m*n]` 上二分最小的 `v` 使 `count(v) >= k` 即为答案。

总复杂度 `O(m log(mn))`。与 440 题的 `findKthNumber` 撞名，本仓库改名为 `findKthNumberII`。