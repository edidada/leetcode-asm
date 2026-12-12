# 1032. Stream of Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/stream-of-characters/)

## 思路

把每个单词**倒序**插入一棵字典树，节点用静态数组存放（`26` 个子节点 + 词尾标记）。查询时把字符写进环形缓冲，从最近一个字符开始沿树向前回溯，最多回溯 `maxWordLen` 步；任何一步落到词尾标记上就返回 `true`。

环形缓冲长度取 `8192`，用 `& 8191` 取模，避免为每个实例动态扩容。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 建树：O(总字符数)
- 单次查询：O(最长单词长度)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。