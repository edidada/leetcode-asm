# 69. Sqrt(x)（GAS 版）

[LeetCode](https://leetcode.com/problems/sqrtx/)

## 思路

二分最大 r 使 r*r <= x，乘法用 64 位避免溢出。

## GAS 要点

- imulq %r10, %r11 计算 mid^2 后与 64 位 x 比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log x)
- 空间：O(1)
