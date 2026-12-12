# 1584. Min Cost to Connect All Points

[LeetCode](https://leetcode.com/problems/min-cost-to-connect-all-points/)

## 思路

完全图上的最小生成树，边权为曼哈顿距离。点数最多 1000、边数 O(n²)，用 Prim 的朴素实现最合适：

- `dist[i]` 记录未访问点到当前生成树的最短距离；
- 每轮取 `dist` 最小的未访问点加入，并用它松弛其他点。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
