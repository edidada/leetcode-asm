# 879. Profitable Schemes

二维背包：`dp[j][k]` 表示恰好用 `j` 个人、利润达到 `min(k, minProfit)` 的方案数。对每个犯罪倒序枚举 `j`、`k` 更新，最后把 `dp[j][minProfit]`（j=0..n）求和。

- 时间 O(groupSize * n * minProfit)，空间 O(n * minProfit)。