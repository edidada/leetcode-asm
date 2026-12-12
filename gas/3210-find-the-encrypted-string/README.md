# 3210. Find the Encrypted String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-encrypted-string/)

## 思路

设字符串长度为 `n`，加密结果的第 `i` 个字符为 `s[(i + k) % n]`。先把 `k` 对 `n` 取模，再逐位复制到静态缓冲区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

