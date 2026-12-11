# 3075. Maximize Happiness of Selected Children

[LeetCode](https://leetcode.com/problems/maximize-happiness-of-selected-children/)

## 思路

每次选走一个孩子后，剩下的孩子快乐值都减 1，所以越早选越划算：按快乐值降序排，第 i 个（从 0 开始）被选中时实际贡献是 `max(h - i, 0)`。取前 k 个累加。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
