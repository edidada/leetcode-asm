# 3345. Smallest Divisible Digit Product I

[LeetCode](https://leetcode.com/problems/smallest-divisible-digit-product-i/)

## 思路

从 n 开始逐个尝试，计算当前数各位数字之积，若能被 t 整除则返回。
数字中出现 0 时乘积为 0，可被任意正整数 t 整除。

## 复杂度

- 时间：O((x - n + 1) · log x)，x 为答案
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
