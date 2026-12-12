# 3908. Valid Digit Number（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-digit-number/)

## 思路

十进制循环取余：每次比较余数与 `x` 记录是否出现，循环结束时最后剩下的一次余数就是首位，据此判断「出现过且首位不等于 x」。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
