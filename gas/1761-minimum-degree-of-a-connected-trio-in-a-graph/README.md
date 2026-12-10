# 1761. Minimum Degree of a Connected Trio in a Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-degree-of-a-connected-trio-in-a-graph/)

## 思路

用邻接矩阵记录无向边并统计度数，枚举 i 小于 j 小于 k 的三元组检查两两相连。

## GAS 要点

- 三元组的度为三者度数和减 6；邻接矩阵按 n*n 展平，n 不超过 400。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^3)
- 空间：O(n^2)
