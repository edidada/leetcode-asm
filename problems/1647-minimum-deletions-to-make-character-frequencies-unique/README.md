# 1647. Minimum Deletions to Make Character Frequencies Unique

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-character-frequencies-unique/)

## 思路

先统计 26 个字母各自出现的次数。用一个集合记录已经被占用的频次，依次处理每个频次：

- 如果当前频次没被占用，直接保留；
- 否则不断把频次减 1，并累计一次删除，直到频次为 0 或找到一个空闲频次。

频次为 0 的字母无需占用任何位置。

## 复杂度

- 时间：O(n + Σf)，最坏 O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
