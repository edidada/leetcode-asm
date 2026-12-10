# 92. Reverse Linked List II（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-linked-list-ii/)

## 思路

哑结点走到区间前驱，再用头插法把区间逐结点翻到前驱之后。

## GAS 要点

- 头插三条 movq 依次改写 first->next、cur->next、prev->next。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
