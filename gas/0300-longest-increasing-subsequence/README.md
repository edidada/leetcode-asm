# 300. Longest Increasing Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-increasing-subsequence/)

## 思路

贪心 + 二分维护 tails：tails[i] 是长度 i+1 的上升子序列的最小末尾。

## GAS 要点

- 二分在 tails 上查找第一个 >= x 的位置并覆盖。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
