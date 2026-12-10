# 203. Remove Linked List Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-linked-list-elements/)

## 思路

先跳过头部所有目标值，再用前驱指针摘除中间结点。

## GAS 要点

- 摘除时 movq 8(%rcx), %rdx 后改写前驱 next。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
