# 1663. Smallest String With A Given Numeric Value（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-string-with-a-given-numeric-value/)

## 思路

先全部填 a，剩余值从末尾尽量填 z，最后一个非 z 位置填 a 加剩余值。

## GAS 要点

- 每填一个 z 就减 25，直到剩余不足 26。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
