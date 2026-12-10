# 1758. Minimum Changes To Make Alternating String（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-changes-to-make-alternating-string/)

## 思路

统计与 0101... 和 1010... 两种模式不同的位置数，取较小值。

## GAS 要点

- 两种模式的差异数之和等于字符串长度，因此只统计一种再相减即可。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
