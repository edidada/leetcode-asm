# 3634. Minimum Removals to Balance Array

[LeetCode](https://leetcode.com/problems/minimum-removals-to-balance-array/)

## 思路

排序后就是找一个最长的子数组，满足 max <= min*k。双指针滑窗即可，答案 = n - 最长窗口长度。乘积要用 64 位避免溢出。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
