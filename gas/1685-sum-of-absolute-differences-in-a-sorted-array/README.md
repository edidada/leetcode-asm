# 1685. Sum of Absolute Differences in a Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-absolute-differences-in-a-sorted-array/)

## 思路

利用前缀和把每个位置的绝对值和拆成左侧与右侧两部分分别计算。

## GAS 要点

- 左侧为 nums[i]*i-prefix，右侧为右侧元素和减去 nums[i]*(n-1-i)；全程 64 位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
