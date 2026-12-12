# 4006. Count Valid Prefixes（GAS 版）

[LeetCode](https://leetcode.com/problems/count-valid-prefixes/)

## 思路

二进制串某个前缀能重排成交替串的充要条件是 0 与 1 的个数差不超过 1，逐字符维护计数即可计数有效前缀。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
