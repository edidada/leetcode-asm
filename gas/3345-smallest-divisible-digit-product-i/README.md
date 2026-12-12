# 3345. Smallest Divisible Digit Product I（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-divisible-digit-product-i/)

## 思路

从 n 开始逐个尝试，计算当前数各位数字之积，若能被 t 整除则返回。
数字中出现 0 时乘积为 0，可被任意正整数 t 整除。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((x - n + 1) · log x)，x 为答案
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
