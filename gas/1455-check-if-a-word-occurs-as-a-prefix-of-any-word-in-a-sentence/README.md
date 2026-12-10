# 1455. Check If a Word Occurs As a Prefix of Any Word in a Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-a-word-occurs-as-a-prefix-of-any-word-in-a-sentence/)

## 思路

按空格拆分句子，逐词比较 searchWord 是否为前缀，返回第一个匹配的 1-based 序号。

## GAS 要点

- 两个游标分别走句子与模式串；失败后继续跳过当前单词剩余字符。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)
