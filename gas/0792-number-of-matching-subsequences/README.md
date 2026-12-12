# 792. Number of Matching Subsequences（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-matching-subsequences/)

## 思路

对每个 `word` 用两个指针：指针 `j` 指向 word 当前字符，在 `s` 中从当前位置向后找相同字符；找得到就双指针同时前进，找不到则不是子序列。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(Σ|s|·|word|)
- 空间：O(1)

