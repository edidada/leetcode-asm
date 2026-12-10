# 1856. Maximum Subarray Min-Product（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-subarray-min-product/)

## 思路

单调栈加前缀和：弹出元素时确定以它为最小值的区间，用前缀和求区间和并更新最大乘积。

## GAS 要点

- 哨兵高度 0 保证栈内元素全部出栈；乘积用 64 位后取模。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
