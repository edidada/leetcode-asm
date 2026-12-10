# 141. Linked List Cycle（GAS 版）

[LeetCode](https://leetcode.com/problems/linked-list-cycle/)

## 思路

快慢指针，快指针每次两步，与慢指针相遇即有环。

## GAS 要点

- 每次先检查 fast 与 fast->next 是否为空再前进。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
