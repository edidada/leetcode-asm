# 34. Find First and Last Position of Element in Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/)

## 思路

两次二分分别求左右边界，结果写入静态二元数组。

## GAS 要点

- leaq sr_res(%rip), %r11 取结果缓冲区，movl $2, (%rcx) 写 returnSize。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
