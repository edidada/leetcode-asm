# 3210. Find the Encrypted String

[LeetCode](https://leetcode.com/problems/find-the-encrypted-string/)

## 思路

设字符串长度为 `n`，加密结果的第 `i` 个字符为 `s[(i + k) % n]`。先把 `k` 对 `n` 取模，再逐位复制到静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
