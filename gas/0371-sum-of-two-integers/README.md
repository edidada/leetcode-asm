# 371. Sum of Two Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-two-integers/)

## 思路

32 位模 2^32 加法。

## GAS 要点

- addl 在 32 位下自然回绕，等价于题目要求的无 + 实现。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
