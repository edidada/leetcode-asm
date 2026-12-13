# 823. Binary Trees With Factors

排序后 `dp[i] = 1 + Σ dp[j] * dp[k]`，其中 `a[j] * a[k] = a[i]`（二分查找 k），求和过程对 `1e9+7` 取模。

- 时间 O(n^2 log n)，空间 O(n)。