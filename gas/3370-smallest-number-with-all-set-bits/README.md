# 3370. Smallest Number With All Set Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-number-with-all-set-bits/)

## 思路

统计 n 的二进制位数 bits，满足条件的数是低 bits 位全为 1 的掩码，
即 `2^bits - 1`。逐位左移并补 1 即可构造。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
