# 3536. Maximum Product of Two Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-of-two-digits/)

## 思路

不断对 10 取余取出每一位，同时维护最大的两个数字，最后返回二者乘积。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
