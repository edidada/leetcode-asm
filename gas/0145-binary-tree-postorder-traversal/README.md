# 145. Binary Tree Postorder Traversal（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-tree-postorder-traversal/)

## 思路

递归后序：左、右、根。

## GAS 要点

- 与 144 结构相同，仅在两次递归之后写根值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
