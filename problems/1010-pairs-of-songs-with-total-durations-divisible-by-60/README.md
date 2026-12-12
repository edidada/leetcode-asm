# 1010. Pairs of Songs With Total Durations Divisible by 60

[LeetCode](https://leetcode.com/problems/pairs-of-songs-with-total-durations-divisible-by-60/)

## 思路

两个数之和能被 60 整除，当且仅当它们对 60 的余数互补。扫描时维护每个余数已出现的次数，对当前余数 `r` 累加 `(60-r)%60` 的计数，再把 `r` 的计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(60)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。