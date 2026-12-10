# 2063. Vowels of All Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/vowels-of-all-substrings/)

## 思路

下标 i 的元音出现在 (i+1)*(n-i) 个子串中，累加所有元音的贡献。

## GAS 要点

- 大小写元音都要统计；贡献用 64 位累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
