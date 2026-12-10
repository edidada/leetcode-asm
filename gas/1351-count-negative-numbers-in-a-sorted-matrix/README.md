# 1351. Count Negative Numbers in a Sorted Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/count-negative-numbers-in-a-sorted-matrix/)

## 思路

逐行逐列扫描整个矩阵，统计负数个数。

## GAS 要点

- 行指针从指针数组取，列数从列宽数组取，双重循环即可。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)
