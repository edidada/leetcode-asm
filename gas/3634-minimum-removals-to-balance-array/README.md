# 3634. Minimum Removals to Balance Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-removals-to-balance-array/)

## 思路

排序后就是找一个最长的子数组，满足 max <= min*k。双指针滑窗即可，答案 = n - 最长窗口长度。乘积要用 64 位避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
