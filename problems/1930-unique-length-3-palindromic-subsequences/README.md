# 1930. Unique Length-3 Palindromic Subsequences

[LeetCode](https://leetcode.com/problems/unique-length-3-palindromic-subsequences/)

## 思路

长度为 3 的回文形如 `c d c`。对每个字符 `c`，求出它第一次和最后一次出现的下标，所有位于两者之间的字符 `d` 都能与两端构成一个唯一的回文。用 26 个整数的 `first`、`last` 数组记录位置，再用 32 位掩码记录中间出现过哪些字符，最后统计置位数即可。

## 复杂度

- 时间：O(n + 26·n)
- 空间：O(1)（固定 26 个字符的辅助数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
