# 2492. Minimum Score of a Path Between Two Cities（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-score-of-a-path-between-two-cities/)

## 思路

路径可以重复经过城市和道路，因此城市 1 所在连通分量中的任意一条边都可以
通过往返绕行纳入路径。答案就是该连通分量内最小的边权。

从城市 1 开始 BFS，遍历所有可达节点，同时更新它们相邻边权的最小值。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

