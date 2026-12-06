# 1455. Check If a Word Occurs As a Prefix of Any Word in a Sentence

[LeetCode](https://leetcode.com/problems/check-if-a-word-occurs-as-a-prefix-of-any-word-in-a-sentence/)

## 思路

按空格把句子拆成单词，对每个单词从头与 `searchWord` 比较。若 `searchWord` 先结束，说明它是该单词的前缀，返回当前 1-based 单词序号；全部单词都不匹配则返回 -1。

## 复杂度

- 时间：O(n·m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
