# 876. Middle of the Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/middle-of-the-linked-list/)

## 思路

快慢指针：快指针每次两步、慢指针每次一步。

## GAS 要点

- 先检查 fast 与 fast->next 非空再前进。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
