# 3918. Sum of Primes Between Number and Its Reverse（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-primes-between-number-and-its-reverse/)

## 思路

先按位除法求出十进制反转值，再确定区间端点；对区间内每个数用试除法判质数并累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(V) * V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
