# 1451. Rearrange Words in a Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/rearrange-words-in-a-sentence/)

## 思路

解析出所有单词，按长度做稳定插入排序，再拼接为小写、首字母大写的句子。

## GAS 要点

- 单词用起始下标与长度两张表记录；插入排序只在长度严格更大时后移，保证稳定性。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
