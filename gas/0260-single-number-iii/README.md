# 260. Single Number III（GAS 版）

[LeetCode](https://leetcode.com/problems/single-number-iii/)

## 思路

全体异或得到两孤立数的异或，取最低有效位分组后分别异或。

## GAS 要点

- negl + andl 求得最低有效位掩码，testl 分组。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
