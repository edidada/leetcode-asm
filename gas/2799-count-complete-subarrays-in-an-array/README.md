# 2799. Count Complete Subarrays in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/count-complete-subarrays-in-an-array/)

## 思路

先统计整个数组有多少种不同元素，记为 `D`。然后用滑动窗口统计包含全部 `D` 种元素的子数组：右端不断扩展，当窗口满足条件时，所有以当前左端开头、右端不小于当前右端的子数组都合法，共有 `n - right` 个；随后左端右移，直到窗口不再完整。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V 为值域大小
- 空间：O(V)

