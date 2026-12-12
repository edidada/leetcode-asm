# 3746. Minimum String Length After Balanced Removals

[LeetCode](https://leetcode.com/problems/minimum-string-length-after-balanced-removals/)

## 思路

任何 “a 的个数等于 b 的个数” 的子串都能整体删掉。只要 a 和 b 都还有剩余，总能找到相邻的一对 ab 或 ba（或更长的平衡段）删掉，所以最后只剩多出来的那种字符，答案是 |cnt(a) - cnt(b)|。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
