# 1252. Cells with Odd Values in a Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/cells-with-odd-values-in-a-matrix/)

## 思路

用字节矩阵模拟所有行、列加一操作，最后统计奇数值格子。

## GAS 要点

- incb 直接对内存字节自增；行偏移用 imull 求 row*n。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n + k*(m+n))
- 空间：O(m*n)
