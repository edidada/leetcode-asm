# 813. Largest Sum of Averages

先求前缀和，再做区间 DP：`dp[i][j]` 表示把前 `i` 个数切成 `j` 段能得到的最大的「各段平均值之和」。
转移时枚举最后一段的起点 `m`：

```
dp[i][j] = max(dp[m][j-1] + (pre[i] - pre[m]) / (i - m)),  j-1 <= m < i
```

答案是 `dp[n][min(k, n)]`。`dp` 用 101×101 的静态双精度表，`O(k·n²)`。