# 3719. Longest Balanced Subarray I

[LeetCode](https://leetcode.com/problems/longest-balanced-subarray-i/)

## 思路

子数组长度不大（n <= 1500），枚举左端点，右端点向右扫描，用时间戳数组 O(1) 判断某个值是否第一次出现，同时维护不同偶数个数和不同奇数个数，两者相等时更新答案。总复杂度 O(n^2)。

## 复杂度

- 时间：O(n^2)
- 空间：O(max nums)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
