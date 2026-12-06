# 1347. Minimum Number of Steps to Make Two Strings Anagram

[LeetCode](https://leetcode.com/problems/minimum-number-of-steps-to-make-two-strings-anagram/)

## 思路

用长度 26 的计数数组记录 `s` 与 `t` 的字符频次差：
遍历 `s` 时对应计数加一，遍历 `t` 时对应计数减一。
差值中为正的部分表示 `s` 中多余的字符，这些字符需要被替换，累加即为答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
