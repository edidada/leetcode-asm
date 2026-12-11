# 3010. Divide an Array Into Subarrays With Minimum Cost I（GAS 版）

[LeetCode](https://leetcode.com/problems/divide-an-array-into-subarrays-with-minimum-cost-i/)

## 思路

分成三个子数组时，第一段起点固定是 `nums[0]`，另外两段的起点可以在剩余元素中任选。因此答案为 `nums[0]` 加上剩余元素中最小的两个值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

