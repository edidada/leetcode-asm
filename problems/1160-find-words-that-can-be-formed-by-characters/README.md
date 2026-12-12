# 1160. Find Words That Can Be Formed by Characters

[LeetCode](https://leetcode.com/problems/find-words-that-can-be-formed-by-characters/)

## 思路

统计 `chars` 里每个字母的可用次数。

对每个单词，统计它自己的字母次数，逐字母与可用次数比较：只要某个字母超出，就说明这个词拿不出来；全部字母都够用，就把单词长度累加进答案。

## 复杂度

- 时间：O(总字符数 + 26·单词数)
- 空间：O(1)，26 的计数数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。