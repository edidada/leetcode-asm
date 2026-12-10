# 1342. Number of Steps to Reduce a Number to Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-steps-to-reduce-a-number-to-zero/)

## 思路

偶数除以 2，奇数减 1，统计步数。

## GAS 要点

- testl $1 判断奇偶，shrl 完成除二。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
