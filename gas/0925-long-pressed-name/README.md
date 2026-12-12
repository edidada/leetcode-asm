# 925. Long Pressed Name（GAS 版）

[LeetCode](https://leetcode.com/problems/long-pressed-name/)

## 思路

两组连续段对齐比较：`typed` 中同一字符的连续长度必须不小于 `name` 中对应的连续长度，两个串都必须恰好走完。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
