# 961. N-Repeated Element in Size 2N Array（GAS 版）

[LeetCode](https://leetcode.com/problems/n-repeated-element-in-size-2n-array/)

## 思路

用标记数组找第一个重复出现的值。

## GAS 要点

- 标记数组按值直接下标，重复即返回该值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)
