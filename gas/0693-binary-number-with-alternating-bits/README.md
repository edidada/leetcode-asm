# 693. Binary Number with Alternating Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-number-with-alternating-bits/)

## 思路

x = n ^ (n >> 1)，x & (x + 1) == 0 说明相邻位交替。

## GAS 要点

- shrl \ 与 andl 组合完成判定。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
