# 3558. Number of Ways to Assign Edge Weights I（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-assign-edge-weights-i/)

## 思路

先建树并从根节点 1 做 BFS，求出最大深度 `d`。路径上有 `d` 条边，每条边权为 1 或 2；总权为奇数的方案数等于 `2^(d-1)`（`d >= 1`）。最后对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
