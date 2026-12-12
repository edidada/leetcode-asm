# 3742. Maximum Path Score in a Grid

[LeetCode](https://leetcode.com/problems/maximum-path-score-in-a-grid/)

## 思路

网格 DP，状态里带上“已花代价”。逐格推出 dp[代价] = 最大得分：进入某格时代价加 (该格值 > 0)，得分加该格值，来源只能是从上方或左方。用两行缓冲（上一行 + 当前行）滚动，代价维度 0..k，不可达记 -1。

## 复杂度

- 时间：O(m n k)
- 空间：O(n k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
