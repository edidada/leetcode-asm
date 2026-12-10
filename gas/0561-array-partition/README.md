# 561. Array Partition（GAS 版）

[LeetCode](https://leetcode.com/problems/array-partition/)

## 思路

计数排序后取每对中较小者（排序后偶数下标元素）。

## GAS 要点

- 值平移 10000 后作非负下标；xorl \ 翻转配对开关。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
