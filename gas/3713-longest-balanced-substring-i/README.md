# 3713. Longest Balanced Substring I（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-balanced-substring-i/)

## 思路

`n <= 1000`，直接枚举左右端点，维护 26 个字母的计数；每加入一个字符后，用一次 O(26) 扫描求「非零计数」的最小值与最大值，两者相等即平衡。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² · 26)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
