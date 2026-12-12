# 3918. Sum of Primes Between Number and Its Reverse

[LeetCode](https://leetcode.com/problems/sum-of-primes-between-number-and-its-reverse/)

## 思路

先按位除法求出十进制反转值，再确定区间端点；对区间内每个数用试除法判质数并累加。

## 复杂度

- 时间：O(sqrt(V) * V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
