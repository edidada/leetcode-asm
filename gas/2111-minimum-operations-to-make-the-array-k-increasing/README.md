# 2111. Minimum Operations to Make the Array K-Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-array-k-increasing/)

## 思路

`k`-递增只要求同余类内的元素非递减：把下标按 `i % k` 分组，每组独立处理。

每组要保留尽可能多的元素不动，即求该组的「最长非递减子序列」（LNDS）。用耐心排序维护 `tails`，长度用 `upper_bound` 更新，复杂度 O(m log m)。答案 = `n - Σ LNDS`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
