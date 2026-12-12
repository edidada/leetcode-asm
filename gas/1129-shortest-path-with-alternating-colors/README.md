# 1129. Shortest Path with Alternating Colors（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-path-with-alternating-colors/)

## 思路

状态定义为 `(节点, 最后一条边的颜色)`，共 `2n` 种；起点是节点 0 的两种颜色状态，距离都为 0。

BFS 时，从 `(v, c)` 只能走「颜色为 `1-c`」的边：把两种颜色的边分别建一张邻接矩阵，遍历所有 `u` 检查 `matrix[u][v]`。

每个状态只会被访问一次，`dist[state]` 记录最短步数。最后每个节点取两种颜色状态中的较小值，都不可达就是 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（邻接矩阵遍历）
- 空间：O(n²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。