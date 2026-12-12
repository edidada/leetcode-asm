# 2099. Find Subsequence of Length K With the Largest Sum

[LeetCode](https://leetcode.com/problems/find-subsequence-of-length-k-with-the-largest-sum/)

## 思路

把 `(值, 原下标)` 按值降序排序，取前 `k` 个并标记它们的下标；再按原数组顺序扫描输出被标记的元素，保证相对顺序不变。

## 复杂度

- 时间：O(n²)（插入排序，n ≤ 1000）
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
