# 144. Binary Tree Preorder Traversal（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-tree-preorder-traversal/)

## 思路

递归前序：根、左、右，结果写静态缓冲区。

## GAS 要点

- pp_idx(%rip) 作为静态计数器，递归前 pushq %rbx 保持对齐。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
