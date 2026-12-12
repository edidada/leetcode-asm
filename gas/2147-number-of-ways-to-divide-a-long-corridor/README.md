# 2147. Number of Ways to Divide a Long Corridor（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-divide-a-long-corridor/)

## 思路

先记录所有座位的位置。必须满足座位数为非零偶数，否则无解。

把座位两两分组，第 `i` 组的第二座与第 `i+1` 组的第一座之间的每个空隙都可以选择放/不放隔板，因此方案数是这些间隔长度（座位下标差）的连乘，对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
