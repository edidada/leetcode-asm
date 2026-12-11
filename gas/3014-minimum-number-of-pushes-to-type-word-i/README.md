# 3014. Minimum Number of Pushes to Type Word I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-pushes-to-type-word-i/)

## 思路

键盘有 8 个按键，每个按键上第 1 个字母按 1 次、第 2 个按 2 次、第 3 个按 3 次……为了让总按键次数最少，应把出现次数最多的字母安排在代价最低的位置。统计 26 个字母的频次后降序排序，第 `i` 个字母的代价为 `i / 8 + 1`，加权求和。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(26)

