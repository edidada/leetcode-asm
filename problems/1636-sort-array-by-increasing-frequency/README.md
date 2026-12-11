# 1636. Sort Array by Increasing Frequency

[LeetCode](https://leetcode.com/problems/sort-array-by-increasing-frequency/)

## 思路

值域只有 `-100..100`，用 201 个桶统计频次；然后按频次从 1 到 n 遍历，同一频次内数值从大到小输出，正好满足"频次升序、同频次数值降序"。

## 复杂度

- 时间：O(n + 201·n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
