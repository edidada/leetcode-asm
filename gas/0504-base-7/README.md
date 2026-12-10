# 504. Base 7（GAS 版）

[LeetCode](https://leetcode.com/problems/base-7/)

## 思路

反复除以 7 取余，最后反转字符串并补负号。

## GAS 要点

- divl 同时得到商与余数，addb \ 转字符。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
