# 3032. Count Numbers With Unique Digits II

[LeetCode](https://leetcode.com/problems/count-numbers-with-unique-digits-ii/)

## 思路

区间上界不超过 1000，直接枚举 `[a, b]` 中每个数。用 10 位二进制掩码记录出现过的数字，逐位取模检查是否重复。

## 复杂度

- 时间：O((b - a + 1) log b)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
