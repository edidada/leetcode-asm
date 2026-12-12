# 926. Flip String to Monotone Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/flip-string-to-monotone-increasing/)

## 思路

从左往右扫描，维护 `ones`（已见 1 的个数）与 `flips`（把已见 0 全翻成 1 的花费）。每读一个字符后令 `flips = min(flips, ones)`，含义是“从这里开始把后面全部当 1”，最终 flips 即答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
