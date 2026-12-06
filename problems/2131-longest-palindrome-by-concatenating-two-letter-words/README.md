# 2131. Longest Palindrome by Concatenating Two Letter Words

[LeetCode](https://leetcode.com/problems/longest-palindrome-by-concatenating-two-letter-words/)

## 思路

用 `26 x 26` 的频次表统计所有长度为 2 的单词。

- 对 `a != b` 的词，它与 `(b, a)` 可以成对放在回文两侧，每对贡献 4 个字符；
- 对 `a == b` 的词，每两词贡献 4 个字符，若还剩一个则可以放在回文中心，额外贡献 2 个字符；
- 中心最多只能放一个词。

## 复杂度

- 时间：O(总字符数 + 26²)
- 空间：O(26²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
