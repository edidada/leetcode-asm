# 788. Rotated Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/rotated-digits/)

## 思路

对 `1..n` 的每个数按十进制拆位：只要含 `3/4/7` 立即无效；含 `2/5/6/9` 说明旋转后数值不同，计数加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

