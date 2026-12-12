# 2223. Sum of Scores of Built Strings

[LeetCode](https://leetcode.com/problems/sum-of-scores-of-built-strings/)

## 思路

`s[i..]` 与 `s` 的最长公共前缀长度正是字符串的 Z 值，所以答案就是所有 Z 值之和（含 `z[0]=n`）。

用标准 Z 算法：维护当前最右匹配区间 `[l, r)`，区间内的 `z[i]` 可从 `z[i-l]` 起步再扩展。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
