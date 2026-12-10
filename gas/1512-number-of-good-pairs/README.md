# 1512. Number of Good Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-good-pairs/)

## 思路

枚举所有 i 小于 j，统计 nums[i] 等于 nums[j] 的数对。

## GAS 要点

- 双重循环内层从 i+1 开始，比较命中即累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
