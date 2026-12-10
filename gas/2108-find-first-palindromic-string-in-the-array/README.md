# 2108. Find First Palindromic String in the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-first-palindromic-string-in-the-array/)

## 思路

按顺序用双指针判断每个单词是否回文，返回第一个回文串。

## GAS 要点

- 都不满足时返回指向空串的只读地址。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(total chars)
- 空间：O(1)
