# 242. Valid Anagram

[LeetCode](https://leetcode.com/problems/valid-anagram/)

## 思路

用 26 个计数器统计 s 的字母，再用 t 抵消，最后检查计数全为零且长度相等。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
