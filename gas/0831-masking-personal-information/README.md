# 831. Masking Personal Information（GAS 版）

[LeetCode](https://leetcode.com/problems/masking-personal-information/)

## 思路

先看是否含 `@`：邮箱则整体转小写，本地部分保留首尾、中间放 5 个 `*`。电话则先收集全部数字，按数字位数（10/11/12/13）选前缀，再拼上末尾 4 位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

