# 700. Search in a Binary Search Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/search-in-a-binary-search-tree/)

## 思路

利用 BST 性质迭代查找。

## GAS 要点

- 小于目标走 left(8)，大于走 right(16)。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(h)
- 空间：O(1)
