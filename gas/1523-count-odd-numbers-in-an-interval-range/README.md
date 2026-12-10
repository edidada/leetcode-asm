# 1523. Count Odd Numbers in an Interval Range（GAS 版）

[LeetCode](https://leetcode.com/problems/count-odd-numbers-in-an-interval-range/)

## 思路

区间内奇数个数等于 (high+1)/2 减去 low/2。

## GAS 要点

- 两个除法都用算术右移实现，直接相减即可。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
