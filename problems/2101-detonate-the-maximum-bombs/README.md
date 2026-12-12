# 2101. Detonate the Maximum Bombs

[LeetCode](https://leetcode.com/problems/detonate-the-maximum-bombs/)

## 思路

把炸弹看成有向图：`i -> j` 当且仅当 `j` 的圆心落在 `i` 的爆炸圆内，即 `dx²+dy² ≤ r_i²`（64 位比较避免溢出）。

对每个炸弹做一次 BFS 统计可达数量，取最大值。边不显式建图，遍历时按需判定。

## 复杂度

- 时间：O(n³)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
