# 3827. Count Monobit Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/count-monobit-integers/)

## 思路

全 0 只有 0 本身，全 1 则是 `2^k - 1`。于是从 1 开始按 `x = 2x + 1` 递推并计数，直到超过 n。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
