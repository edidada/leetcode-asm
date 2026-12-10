# 1985. Find the Kth Largest Integer in the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-kth-largest-integer-in-the-array/)

## 思路

按数值把字符串升序排序（先比长度，再逐位比较），返回下标 n-k。

## GAS 要点

- 比较函数返回 a 是否大于 b；堆排序每个下沉步骤都调用该比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n * L)
- 空间：O(1)
