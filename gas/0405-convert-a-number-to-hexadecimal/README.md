# 405. Convert a Number to Hexadecimal（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-a-number-to-hexadecimal/)

## 思路

按 32 位无符号数每 4 位取一个十六进制字符，最后反转。

## GAS 要点

- .ascii 定义字符表，shrl \ 逐段右移取低 4 位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
