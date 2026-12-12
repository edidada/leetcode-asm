# 2531. Make Number of Distinct Characters Equal

[LeetCode](https://leetcode.com/problems/make-number-of-distinct-characters-equal/)

## 思路

一次交换只会影响 `word1` 中的字母 `a` 和 `word2` 中的字母 `b`。

先统计两串 26 个字母的出现次数与去重字符数 `d1`、`d2`，然后枚举所有 `cnt1[a] > 0 且 cnt2[b] > 0` 的字母对，按「`a` 是否在 word1 中只出现一次」「`b` 是否在 word1 中缺失」等四种情况 O(1) 算出交换后的去重字符数，相等即返回真。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
