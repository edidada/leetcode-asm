# 2609. Find the Longest Balanced Substring of a Binary String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-longest-balanced-substring-of-a-binary-string/)

## 思路

扫描每段 0 后接 1 的连续区间，候选长度为 2*min(零个数, 一个数)。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

