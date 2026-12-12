# 1091. Shortest Path in Binary Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-path-in-binary-matrix/)

## 思路

边权都是 1，直接八方向 BFS：

- 起点或终点是 1 时无解，返回 -1；
- 队列里存打包后的坐标 `r * cols + c`；
- `dist[]` 记录每个格子第一次被访问时的步数，同时充当访问标记（-1 表示未访问）；
- 扩展到终点即返回其步数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。