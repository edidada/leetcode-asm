# 234. Palindrome Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/palindrome-linked-list/)

## 思路

把结点值复制到静态数组，再双指针判断回文。

## GAS 要点

- leal -1(%rcx), %r9d 求末尾下标，比较向中间收拢。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
