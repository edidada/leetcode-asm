# 235. Lowest Common Ancestor of a Binary Search Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/)

## 思路

利用 BST 有序性迭代下降：都更小往左、都更大往右，否则当前结点即答案。

## GAS 要点

- 先取出 p/q 的值到 r8d/r9d，再在树上逐层比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(h)
- 空间：O(1)
