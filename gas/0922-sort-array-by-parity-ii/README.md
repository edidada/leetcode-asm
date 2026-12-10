# 922. Sort Array By Parity II（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-array-by-parity-ii/)

## 思路

偶数下标放偶数、奇数下标放奇数，两个指针找到错位元素后交换。

## GAS 要点

- 指针每次步进 2，addl \ 完成。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
