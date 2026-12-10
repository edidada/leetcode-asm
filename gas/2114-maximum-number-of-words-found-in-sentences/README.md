# 2114. Maximum Number of Words Found in Sentences（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-words-found-in-sentences/)

## 思路

每个句子的单词数等于空格数加一，遍历所有句子取最大值。

## GAS 要点

- 逐字符扫描，遇到空格累加；末尾统一结束。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(total chars)
- 空间：O(1)
