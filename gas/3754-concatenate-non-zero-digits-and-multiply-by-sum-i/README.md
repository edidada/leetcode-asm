# 3754. Concatenate Non-Zero Digits and Multiply by Sum I（GAS 版）

[LeetCode](https://leetcode.com/problems/concatenate-non-zero-digits-and-multiply-by-sum-i/)

## 思路

先拆成数位（低位在前），再从高位往低位拼数字：遇到 0 跳过，否则 `x = x * 10 + d` 并累加数位和；最后返回 `x * sum`（64 位）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
