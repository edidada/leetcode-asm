# 2095. Delete the Middle Node of a Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/delete-the-middle-node-of-a-linked-list/)

## 思路

快慢指针找中点并记录前驱，删除中点；只有一个节点时返回空。

## GAS 要点

- 快指针每次两步，慢指针一步；删除时让前驱指向中点的后继。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
