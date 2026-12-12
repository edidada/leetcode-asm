# 831. Masking Personal Information

[LeetCode](https://leetcode.com/problems/masking-personal-information/)

## 思路

先看是否含 `@`：邮箱则整体转小写，本地部分保留首尾、中间放 5 个 `*`。电话则先收集全部数字，按数字位数（10/11/12/13）选前缀，再拼上末尾 4 位。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
