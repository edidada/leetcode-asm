# 35. Search Insert Position（GAS 版）

[LeetCode](https://leetcode.com/problems/search-insert-position/)

## 思路

半开区间二分，未命中时 lo 即插入位置。

## GAS 要点

- sarl $1, %r8d 与 cmpl %edx, %r9d / jl 组合完成比较跳转。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
