# 3065. Minimum Operations to Exceed Threshold Value I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-exceed-threshold-value-i/)

## 思路

每次操作只能删除一个严格小于 `k` 的元素，因此最少操作次数恰好等于数组中 `< k` 的元素个数。一次遍历计数即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

