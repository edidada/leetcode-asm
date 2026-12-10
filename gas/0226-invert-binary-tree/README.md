# 226. Invert Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/invert-binary-tree/)

## 思路

递归交换左右子树并返回根结点。

## GAS 要点

- 先交换本层两个指针，再分别递归新的左右子树。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
