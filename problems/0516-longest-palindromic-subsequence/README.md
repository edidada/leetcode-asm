# 516. Longest Palindromic Subsequence

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：区间 DP，`dp[i][j]` 表示 `s[i..j]` 的最长回文子序列长度：首尾相同取 `dp[i+1][j-1] + 2`，否则取两者较大值。按 `i` 递减计算，只保留相邻两行，空间 O(n)。
- 复杂度：时间 O(n²)，空间 O(n)。

## 测试

- "bbbab" → 4；"cbbd" → 2；"a" → 1；"abcabcabc" → 5。