# 903. Valid Permutations for DI Sequence

`dp[j]` 表示当前长度下末位排名为 j 的合法排列数。遇 `I` 用前缀和、遇 `D` 用后缀和做 O(1) 转移，整体 O(n^2)。

- 时间 O(n^2)，空间 O(n)。