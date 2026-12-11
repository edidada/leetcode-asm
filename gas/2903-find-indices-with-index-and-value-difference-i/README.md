# 2903. Find Indices With Index and Value Difference I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-indices-with-index-and-value-difference-i/)

## 思路

暴力枚举所有下标对 `i` 和 `j >= i + indexDifference`，检查 `|nums[i] - nums[j]| >= valueDifference`。找到第一组就返回；否则返回 `[-1, -1]`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

