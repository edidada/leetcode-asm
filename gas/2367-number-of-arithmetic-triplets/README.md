# 2367. Number of Arithmetic Triplets（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-arithmetic-triplets/)

## 思路

三重循环枚举所有下标组合 `i < j < k`，检查 `nums[j] - nums[i] == diff` 且 `nums[k] - nums[j] == diff`，满足就计数。数组严格递增，可以提前跳过不满足第一段差值的情况。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

