# 492. Construct the Rectangle（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-the-rectangle/)

## 思路

从 floor(sqrt(area)) 向下找第一个能整除 area 的宽度。

## GAS 要点

- 用递增平方逼近 sqrt，再 divl 试除。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(area))
- 空间：O(1)
