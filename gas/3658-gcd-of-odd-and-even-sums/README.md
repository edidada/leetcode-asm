# 3658. GCD of Odd and Even Sums（GAS 版）

[LeetCode](https://leetcode.com/problems/gcd-of-odd-and-even-sums/)

## 思路

前 `n` 个奇数之和为 `n²`，前 `n` 个偶数之和为 `n(n+1)`。对这两个和用欧几里得算法求最大公约数，结果恰好为 `n`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
