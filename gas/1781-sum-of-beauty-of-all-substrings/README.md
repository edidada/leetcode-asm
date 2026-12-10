# 1781. Sum of Beauty of All Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-beauty-of-all-substrings/)

## 思路

枚举所有子串并维护 26 个字母的频次，美丽度为出现次数的最大值减最小值。

## GAS 要点

- 最小值只统计出现过的字母；每个起点重置计数表后逐字符扩展。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * 26)
- 空间：O(1)
