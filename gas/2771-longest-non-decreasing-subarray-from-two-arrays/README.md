# 2771. Longest Non-decreasing Subarray From Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-non-decreasing-subarray-from-two-arrays/)

## 思路

线性 DP：`l1` 表示以当前下标结尾、且该位取 `nums1[i]` 时的最长非降长度，`l2` 对应取 `nums2[i]`。

转移时新值只需与上一位的两种取值分别比较，能接上就 `+1`，否则重新从 1 开始，取较大者。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
