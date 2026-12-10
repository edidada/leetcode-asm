# 94. Binary Tree Inorder Traversal（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-tree-inorder-traversal/)

## 思路

递归中序遍历，结果写入静态缓冲区并统计个数。

## GAS 要点

- 递归前 pushq %rbx 保存结点指针，同时保持 16 字节栈对齐。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
