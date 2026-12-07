# 3121. Count the Number of Special Characters II

[LeetCode](https://leetcode.com/problems/count-the-number-of-special-characters-ii/)

## 思路

一个字母是特殊的，当且仅当它同时以小写和大写出现，且最后一次小写出现的位置
早于第一次大写出现的位置。扫描字符串时分别记录这两个位置，最后统计满足条件的字母数。

## 复杂度

- 时间：O(n)
- 空间：O(1)（两个长度 26 的数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
