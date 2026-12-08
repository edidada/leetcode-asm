# 3556. Sum of Largest Prime Substrings

[LeetCode](https://leetcode.com/problems/sum-of-largest-prime-substrings/)

## 思路

字符串长度不超过 10，直接枚举所有子串并转成整数：

- 小于 2 的数不是质数；
- 用试除法（只试奇数因子）判断质数；
- 维护最大的 3 个不同质数，最后求和。

## 复杂度

- 时间：O(n² * sqrt(10^n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
