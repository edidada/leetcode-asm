# 1508. Range Sum of Sorted Subarray Sums（GAS 版）

[LeetCode](https://leetcode.com/problems/range-sum-of-sorted-subarray-sums/)

## 思路

`n <= 1000`，子数组总数不超过 `n(n+1)/2 ≈ 50 万`，直接枚举所有子数组和放入数组，`qsort` 排序后把第 `left` 到第 `right` 个累加，边加边对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log n)
- 空间：O(n²)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
