# 934. Shortest Bridge（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-bridge/)

## 思路

先用 DFS 把第一座岛的所有格子标记为 2 作为 BFS 的多源起点，再逐层向外扩展；每扩一层桥长加一，首次碰到值为 1 的格子即得答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
