# 3144. Minimum Substring Partition of Equal Character Frequency

[LeetCode](https://leetcode.com/problems/minimum-substring-partition-of-equal-character-frequency/)

## 思路

dp[i] 表示前缀 s[0..i-1] 的最少划分数。对每个 i 从右往左枚举最后一段的起点 j，边扫边累加 26 个字母的出现次数；若所有出现过的字母次数相同（最大次数等于最小正次数），就用 dp[j]+1 更新 dp[i]。

## 复杂度

- 时间：O(n^2 * 26)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
