# 1551. Minimum Operations to Make Array Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-equal/)

## 思路

数组为 1,3,5,...，最少操作数就是把较大一半降到平均值所需的差额之和。

## GAS 要点

- 第 i 项（0-based）需要 n-1-2i 次操作，只累加前 n/2 项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
