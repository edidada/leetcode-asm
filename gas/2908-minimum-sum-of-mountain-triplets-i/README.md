# 2908. Minimum Sum of Mountain Triplets I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-sum-of-mountain-triplets-i/)

## 思路

枚举所有 `i < j < k`，判断是否满足 `nums[i] < nums[j]` 且 `nums[k] < nums[j]`。满足时用三者之和更新最小值；若不存在这样的三元组，返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

