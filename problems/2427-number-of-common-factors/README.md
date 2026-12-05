# 2427. Number of Common Factors

[LeetCode](https://leetcode.com/problems/number-of-common-factors/)

## 思路

两个数的公因数集合等于它们最大公约数的因数集合。先用辗转相除法求 `gcd(a, b)`，再枚举 1..gcd 中能整除 gcd 的数并计数。

## 复杂度

- 时间：O(log min(a,b) + gcd(a,b))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
