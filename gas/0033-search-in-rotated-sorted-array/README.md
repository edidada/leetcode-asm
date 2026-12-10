# 33. Search in Rotated Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/search-in-rotated-sorted-array/)

## 思路

二分并判断哪一半有序，再决定收缩方向。

## GAS 要点

- shrl $1, %eax 求中点（下标非负，可用逻辑右移）。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
