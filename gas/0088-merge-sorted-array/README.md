# 88. Merge Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-sorted-array/)

## 思路

从后向前归并，避免覆盖 nums1 中尚未处理的元素。

## GAS 要点

- leal -1(%rsi,%rcx), %r9d 一次用两个 32 位参数算出写入下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)
