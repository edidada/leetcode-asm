# 2873. Maximum Value of an Ordered Triplet I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-of-an-ordered-triplet-i/)

## 思路

直接枚举所有满足 `i < j < k` 的三元组，计算 `(nums[i] - nums[j]) * nums[k]` 并取最大值。乘积可能超过 32 位，需要用 64 位有符号运算。若所有值都不大于 0，返回 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

