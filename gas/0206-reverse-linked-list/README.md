# 206. Reverse Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-linked-list/)

## 思路

三指针迭代反转链表。

## GAS 要点

- 循环内三条 movq 完成 next 重定向。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
