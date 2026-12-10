# 108. Convert Sorted Array to Binary Search Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-sorted-array-to-binary-search-tree/)

## 思路

取中点作根递归建左右子树，天然高度平衡。

## GAS 要点

- 结点从 .bss 静态池按 24 字节分配，bst_next(%rip) 记录池指针。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
