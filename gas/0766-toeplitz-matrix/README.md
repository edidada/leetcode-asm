# 766. Toeplitz Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/toeplitz-matrix/)

## 思路

检查每个元素是否等于左上角相邻元素。

## GAS 要点

- 用 -8(%rdi,%rcx,8) 取上一行，-4 位移取左上角元素。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)
