# 2559. Count Vowel Strings in Ranges

[LeetCode](https://leetcode.com/problems/count-vowel-strings-in-ranges/)

## 思路

先预处理前缀和 `pref`：`pref[i]` 表示前 `i` 个单词中“首尾都是元音”的单词数量。对每个查询区间 `[l, r]`，答案就是 `pref[r + 1] - pref[l]`。

元音判断用 26 字节查找表，避免反复比较。

## 复杂度

- 时间：O(单词总长度 + 查询数)
- 空间：O(wordsSize)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
