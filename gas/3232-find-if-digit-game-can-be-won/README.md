# 3232. Find if Digit Game Can Be Won（GAS 版）

[LeetCode](https://leetcode.com/problems/find-if-digit-game-can-be-won/)

## 思路

Alice 会得到所有一位数或所有两位数（Bob 得到另一组）。分别求一位数之和与两位数之和，只要两者不相等，Alice 选择较大的一组就能获胜。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
