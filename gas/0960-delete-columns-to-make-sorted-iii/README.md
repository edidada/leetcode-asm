# 960. Delete Columns to Make Sorted III

把"保留的列"看作一个按列下标递增的序列：保留列 `a < b` 合法，当且仅当对**每一行**都有 `strs[r][a] <= strs[r][b]`。

于是问题变成在列下标上求最长合法链（与 LIS 同构）：

- `dp[b] = 1`；
- 对每个 `a < b`，若所有行都满足 `strs[r][a] <= strs[r][b]`，则 `dp[b] = max(dp[b], dp[a] + 1)`。

答案 = 列数 − `max(dp)`。复杂度 `O(m² · n)`（`m` 为列数，`n` 为行数）。
