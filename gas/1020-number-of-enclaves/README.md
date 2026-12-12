# 1020. Number of Enclaves（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-enclaves/)

## 思路

先把四条边上所有为 1 的格子入队并标记成 2，然后做多源 BFS，把从边界能连通的陆地全部标成 2。扫一遍统计仍为 1 的格子数，就是无法走到边界的飞地数量。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。