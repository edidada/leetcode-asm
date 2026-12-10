# 628. Maximum Product of Three Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-of-three-numbers/)

## 思路

答案只可能是最大的三个数之积，或最大数乘最小两个负数。

## GAS 要点

- 用 64 位寄存器维护 max1..3 与 min1..2，最后 cmovg 取大。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
