# 2342. Max Sum of a Pair With Equal Sum of Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/max-sum-of-a-pair-with-equal-sum-of-digits/)

## 思路

正整数最多 10 位，数位和不会超过 81，可以直接用数组按数位和分组。每组只关心最大的两个数：遍历时维护最大值和次大值，若次大值存在，就用两者之和更新答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)（`V` 为数字大小，位数最多 10）
- 空间：O(1)（固定 82 组）

