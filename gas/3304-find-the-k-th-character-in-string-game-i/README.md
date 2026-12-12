# 3304. Find the K-th Character in String Game I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-k-th-character-in-string-game-i/)

## 思路

用静态缓冲区模拟字符串增长：每次把当前串的每个字符加 1 后追加到末尾，
长度翻倍，直到长度不小于 k，再返回第 k 个字符。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
