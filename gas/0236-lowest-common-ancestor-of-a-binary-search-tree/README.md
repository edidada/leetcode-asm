# 236. Lowest Common Ancestor of a Binary Search Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/)

## 思路

同上，遇到结点值与 p 或 q 相等即返回。

## GAS 要点

- 每次循环重新从内存取 root/p/q 的值，避免寄存器被下一轮覆盖。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(h)
- 空间：O(1)
