# 387. First Unique Character in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/first-unique-character-in-a-string/)

## 思路

统计 26 个字母出现次数，再找第一个次数为 1 的下标。

## GAS 要点

- 两趟扫描共用同一张计数表。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
