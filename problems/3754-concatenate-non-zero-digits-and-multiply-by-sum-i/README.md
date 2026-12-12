# 3754. Concatenate Non-Zero Digits and Multiply by Sum I

[LeetCode](https://leetcode.com/problems/concatenate-non-zero-digits-and-multiply-by-sum-i/)

## 思路

先拆成数位（低位在前），再从高位往低位拼数字：遇到 0 跳过，否则 `x = x * 10 + d` 并累加数位和；最后返回 `x * sum`（64 位）。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
