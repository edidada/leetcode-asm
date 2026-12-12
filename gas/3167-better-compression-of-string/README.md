# 3167. Better Compression of String（GAS 版）

[LeetCode](https://leetcode.com/problems/better-compression-of-string/)

## 思路

解析每个“字母 + 数字”段，累加 26 个字母的计数，再按字母序输出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

