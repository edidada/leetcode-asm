# 957. Prison Cells After N Days（GAS 版）

[LeetCode](https://leetcode.com/problems/prison-cells-after-n-days/)

## 思路

把 8 个格子压成 8 位掩码当作状态，用 `first[]` 记录每个状态首次出现的步数；一旦状态重复即找到周期，剩余步数取模后继续模拟，可处理 n 达 1e9 的情况。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(min(n, 256)·8)
- 空间：O(256)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
