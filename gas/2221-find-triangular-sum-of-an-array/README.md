# 2221. Find Triangular Sum of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-triangular-sum-of-an-array/)

## 思路

按定义模拟：把数组复制到静态缓冲区，每一轮用 `(a[i] + a[i+1]) % 10`
覆盖前一个位置，长度减一，直到只剩一个元素。因为每轮写的下标都小于
读的下标，所以可以原地进行。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（静态缓冲区）

