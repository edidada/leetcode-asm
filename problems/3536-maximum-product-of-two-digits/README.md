# 3536. Maximum Product of Two Digits

[LeetCode](https://leetcode.com/problems/maximum-product-of-two-digits/)

## 思路

不断对 10 取余取出每一位，同时维护最大的两个数字，最后返回二者乘积。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
