# 2859. Sum of Values at Indices With K Set Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-values-at-indices-with-k-set-bits/)

## 思路

遍历每个下标 `i`，逐位统计 `i` 的二进制表示中 1 的个数。若个数恰好等于 `k`，就把 `nums[i]` 加入答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

