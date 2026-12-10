# 1400. Construct K Palindrome Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-k-palindrome-strings/)

## 思路

需要满足长度不小于 k，且出现奇数次的字符数不超过 k（每个奇数字符要占一个回文中心）。

## GAS 要点

- 一次扫描同时得到长度和频次，再扫 26 个字母统计奇数频次。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
