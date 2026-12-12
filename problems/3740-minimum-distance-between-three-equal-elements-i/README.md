# 3740. Minimum Distance Between Three Equal Elements I

[LeetCode](https://leetcode.com/problems/minimum-distance-between-three-equal-elements-i/)

## 思路

三个下标 i<j<k 的距离是 2*(k-i)，所以同一个值只可能取连续三次出现。维护每个值最近两次出现的位置，第三次出现时用 2*(当前位置 - 更早那次) 更新答案即可。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
