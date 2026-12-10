# 1813. Sentence Similarity III（GAS 版）

[LeetCode](https://leetcode.com/problems/sentence-similarity-iii/)

## 思路

把句子拆词后比较相同的前缀单词数与后缀单词数，两者之和不小于较短句子的单词数即相似。

## GAS 要点

- 拆分只按单个空格进行；前缀与后缀的匹配都不能重叠。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)
