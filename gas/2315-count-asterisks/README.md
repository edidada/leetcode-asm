# 2315. Count Asterisks（GAS 版）

[LeetCode](https://leetcode.com/problems/count-asterisks/)

## 思路

遍历字符串，用一个标志记录当前是否位于一对 `|` 之间。只在竖线外遇到 `*` 时计数，遇到 `|` 翻转标志。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

