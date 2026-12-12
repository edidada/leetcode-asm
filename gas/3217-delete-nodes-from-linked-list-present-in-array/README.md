# 3217. Delete Nodes From Linked List Present in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/delete-nodes-from-linked-list-present-in-array/)

## 思路

值域只有 1e5，用布尔数组标记要删除的值。再在链表前挂一个哑结点，单指针遍历：该删就让前驱跳过它，否则前驱前移，最后返回哑结点的 next。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1e5)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

