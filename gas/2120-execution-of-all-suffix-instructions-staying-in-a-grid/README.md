# 2120. Execution of All Suffix Instructions Staying in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/execution-of-all-suffix-instructions-staying-in-a-grid/)

## 思路

对每个后缀起点分别模拟指令，一旦越界就停止并记录已执行步数。

## GAS 要点

- 网格为 n 乘 n；每步先更新坐标再统一做边界检查。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
