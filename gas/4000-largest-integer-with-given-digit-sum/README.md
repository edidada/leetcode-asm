# 4000. Largest Integer With Given Digit Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-integer-with-given-digit-sum/)

## 思路

若 `s > 9n` 无解返回 -1；否则从左到右每一位填 `min(9, 剩余 s)`，把数值不断乘以 10 累加，得到最大整数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
