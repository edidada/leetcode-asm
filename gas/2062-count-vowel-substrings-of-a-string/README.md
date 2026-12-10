# 2062. Count Vowel Substrings of a String（GAS 版）

[LeetCode](https://leetcode.com/problems/count-vowel-substrings-of-a-string/)

## 思路

固定左端点向右扩展，遇到辅音停止，用 5 位掩码判断五种元音是否齐全。

## GAS 要点

- 掩码等于 31 时累加；辅音立即结束当前左端点。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
