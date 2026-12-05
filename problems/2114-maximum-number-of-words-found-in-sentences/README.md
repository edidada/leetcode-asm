# 2114. Maximum Number of Words Found in Sentences

[LeetCode](https://leetcode.com/problems/maximum-number-of-words-found-in-sentences/)

## 思路

每个句子的单词数等于其中空格的数量加 1。逐个句子扫描空格并维护最大值即可。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
