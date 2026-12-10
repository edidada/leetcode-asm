# 1721. Swapping Nodes in a Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/swapping-nodes-in-a-linked-list/)

## 思路

先找到正数第 k 个节点，再求链表长度定位倒数第 k 个节点，交换两者的值。

## GAS 要点

- 倒数第 k 个即从头走 n-k 步；只交换 val，不改指针。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
