# 1340. Jump Game V（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game-v/)

## 思路

记忆化搜索。从 `i` 出发，可以向左或向右连续跳到比 `arr[i]` 小的格子，最多 `d` 步，途中遇到不小于 `arr[i]` 的格子就停。

`f(i) = 1 + max(f(k))`，`k` 为所有合法落点；`dp` 数组避免重复计算。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n d)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
