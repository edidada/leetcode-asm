# 485. Max Consecutive Ones（GAS 版）

[LeetCode](https://leetcode.com/problems/max-consecutive-ones/)

## 思路

扫描数组，维护当前连续 1 的长度与最大值。

## GAS 要点

- cmovg 一行完成取最大。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
