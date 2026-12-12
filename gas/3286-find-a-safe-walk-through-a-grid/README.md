# 3286. Find a Safe Walk Through a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/find-a-safe-walk-through-a-grid/)

## 思路

把进入格子 `1` 的消耗看作边权 1，进入 `0` 的消耗看作边权 0，问题变成求从
`(0,0)` 到 `(m-1,n-1)` 的最小总消耗。使用 0-1 BFS（双端队列），若最小消耗
严格小于 `health` 则存在安全路径。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
