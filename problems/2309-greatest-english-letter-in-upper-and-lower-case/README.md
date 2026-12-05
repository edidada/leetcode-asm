# 2309. Greatest English Letter in Upper and Lower Case

[LeetCode](https://leetcode.com/problems/greatest-english-letter-in-upper-and-lower-case/)

## 思路

用两个 26 位位图分别记录字符串中出现过的大写字母和小写字母。然后从 `Z` 到 `A` 倒序查找，第一个同时出现在两个位图中的字母就是答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
