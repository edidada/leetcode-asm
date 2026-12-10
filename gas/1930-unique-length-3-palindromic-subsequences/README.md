# 1930. Unique Length-3 Palindromic Subsequences（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-length-3-palindromic-subsequences/)

## 思路

对每个字符记录首次与末次出现位置，中间出现过的不同字符种类数就是该字符贡献的回文数。

## GAS 要点

- 首次/末次表放在栈上；中间字符用 32 位掩码去重，再统计置位数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*26)
- 空间：O(1)
