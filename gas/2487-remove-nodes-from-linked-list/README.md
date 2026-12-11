# 2487. Remove Nodes From Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-nodes-from-linked-list/)

## 思路

一个节点被删除，当且仅当它右侧存在严格更大的值。先把链表反转，此时问题变成
“保留不小于已见最大值的节点”。扫描并重新串接满足条件的节点，最后再反转一次
恢复原顺序。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

