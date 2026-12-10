# 237. Delete Node in a Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/delete-node-in-a-linked-list/)

## 思路

把后继结点的值搬进当前结点，再跳过后继结点。

## GAS 要点

- 两次 movq 8(%rdi) 完成 val/next 的搬移，无需遍历。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
