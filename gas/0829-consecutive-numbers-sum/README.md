# 829. Consecutive Numbers Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/consecutive-numbers-sum/)

## 思路

整数 N 写成连续正整数之和的方案数，等于 N 的奇约数个数。把 N 的因子 2 全部除掉后，统计剩余数的约数个数即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(√n)
- 空间：O(1)

