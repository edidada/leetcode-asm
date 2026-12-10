# 313. Super Ugly Number（GAS 版）

[LeetCode](https://leetcode.com/problems/super-ugly-number/)

## 思路

多指针 DP：每个质数维护指针与候选值，每轮取最小候选并推进对应指针。

## GAS 要点

- 候选值用 imulq 计算，dp 表为 64 位以避免溢出。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*k)
- 空间：O(n+k)
