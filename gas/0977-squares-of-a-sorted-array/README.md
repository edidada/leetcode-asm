# 977. Squares of a Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/squares-of-a-sorted-array/)

## 思路

平方后最大值必在两端，双指针从两端取较大者从结果末尾向前填。

## GAS 要点

- imull %eax, %eax 求平方，写入位置与 right 同步递减。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
