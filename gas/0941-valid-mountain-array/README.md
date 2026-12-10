# 941. Valid Mountain Array（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-mountain-array/)

## 思路

先严格上升、再严格下降，且峰值不能在起点或终点。

## GAS 要点

- leal -1(%rsi) 求末尾下标用于判断峰位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
