# 83. Remove Duplicates from Sorted List（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-sorted-list/)

## 思路

单指针遍历，遇到相同值就摘除后继结点。

## GAS 要点

- movq 8(%r9), %r10 取后继的后继后直接改写当前结点 next。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
