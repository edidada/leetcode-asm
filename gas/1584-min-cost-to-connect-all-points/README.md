# 1584. Min Cost to Connect All Points（GAS 版）

[LeetCode](https://leetcode.com/problems/min-cost-to-connect-all-points/)

## 思路

完全图上的最小生成树，边权为曼哈顿距离。点数最多 1000、边数 O(n²)，用 Prim 的朴素实现最合适：

- `dist[i]` 记录未访问点到当前生成树的最短距离；
- 每轮取 `dist` 最小的未访问点加入，并用它松弛其他点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
