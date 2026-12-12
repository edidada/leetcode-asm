# 3765. Complete Prime Number

[LeetCode](https://leetcode.com/problems/complete-prime-number/)

## 思路

拆出所有数位后，枚举前缀（`p = p * 10 + d`）与后缀（`num % 10^k`），逐个试除判素；任意一个不是素数即返回 false。

## 复杂度

- 时间：O(位数^2 * sqrt(num))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
