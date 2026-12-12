# 3745. Maximize Expression of Three Elements

[LeetCode](https://leetcode.com/problems/maximize-expression-of-three-elements/)

## 思路

a + b - c 要最大，就取最大的两个数当 a、b，最小的数当 c（下标不同，排序后取首尾即可）。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
