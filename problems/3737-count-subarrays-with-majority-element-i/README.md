# 3737. Count Subarrays With Majority Element I

[LeetCode](https://leetcode.com/problems/count-subarrays-with-majority-element-i/)

## 思路

n <= 1000，枚举左端点，右端点向右扫并同时统计 target 出现次数与长度，只要 2*cnt > len 就累加。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
