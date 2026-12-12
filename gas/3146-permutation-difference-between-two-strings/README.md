# 3146. Permutation Difference between Two Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/permutation-difference-between-two-strings/)

## 思路

先用一个下标表记录 `t` 中每个字母出现的位置，再遍历 `s`，对每个位置累加 `|i - pos(s[i])|`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个下标的固定表）

