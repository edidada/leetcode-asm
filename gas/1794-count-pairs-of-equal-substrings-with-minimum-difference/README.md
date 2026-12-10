# 1794. Count Pairs of Equal Substrings With Minimum Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/count-pairs-of-equal-substrings-with-minimum-difference/)

## 思路

等价子串取长度 1 最优，对每个字符用它在 firstString 的首次位置与在 secondString 的末次位置求差，取最小并计数。

## GAS 要点

- 两张 26 项表分别记录首次与末次出现位置；只统计两串都出现的字符。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m + 26)
- 空间：O(1)
