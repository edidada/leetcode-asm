# 1332. Remove Palindromic Subsequences（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-palindromic-subsequences/)

## 思路

空串返回 0，本身回文返回 1，否则返回 2（先删全部 a 再删全部 b）。

## GAS 要点

- 只比较首尾字符即可判断回文，无需额外空间。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
