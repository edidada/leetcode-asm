# 172. Factorial Trailing Zeroes（GAS 版）

[LeetCode](https://leetcode.com/problems/factorial-trailing-zeroes/)

## 思路

尾零个数等于 n/5 + n/25 + n/125 + ...。

## GAS 要点

- 循环内反复 divl 5 并累加商。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
