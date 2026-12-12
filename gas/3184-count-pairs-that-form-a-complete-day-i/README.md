# 3184. Count Pairs That Form a Complete Day I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-pairs-that-form-a-complete-day-i/)

## 思路

枚举所有下标对 `(i, j)` 且 `i < j`，把两个小时数相加，若和能被 24 整除就计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

