# 2551. Put Marbles in Bags（GAS 版）

[LeetCode](https://leetcode.com/problems/put-marbles-in-bags/)

## 思路

把 `k` 个袋子分开需要在相邻元素之间选 `k-1` 条「缝隙」，代价差只取决于选了哪些缝隙：每个袋子首尾两端各计一次，中间元素贡献两次；把所有切法相减后，公共部分抵消，差值恰好是所选缝隙的 `weights[i] + weights[i+1]` 之和的差。

于是答案 = 最大的 `k-1` 个缝隙和 − 最小的 `k-1` 个缝隙和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
