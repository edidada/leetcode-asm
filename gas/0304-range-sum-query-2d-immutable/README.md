# 304. Range Sum Query 2D - Immutable

二维前缀和：

- `numMatrixCreate`：分配 `(m+1)×(n+1)` 的 `pre` 数组并清零，`pre[i][j] = a[i-1][j-1] + pre[i-1][j] + pre[i][j-1] - pre[i-1][j-1]`，结果存 `{ int *pre; int w; }`（`w = n+1`）；
- `numMatrixSumRegion`：容斥公式 `pre[r2+1][c2+1] - pre[r1][c2+1] - pre[r2+1][c1] + pre[r1][c1]`。
复杂度：建表 `O(mn)`，每次查询 `O(1)`。
