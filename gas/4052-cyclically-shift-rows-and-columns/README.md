# 4052. Cyclically Shift Rows and Columns（GAS 版）

[LeetCode](https://leetcode.com/problems/cyclically-shift-rows-and-columns/)

## 思路

分两步：先按 `rowShift[i] % n` 把第 i 行写入临时矩阵的 `(j-k+n)%n` 列，再按 `colShift[j] % n` 把它写到输出矩阵的 `(i-k+n)%n` 行。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
