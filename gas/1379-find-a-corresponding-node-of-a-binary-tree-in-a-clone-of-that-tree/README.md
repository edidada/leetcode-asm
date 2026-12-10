# 1379. Find a Corresponding Node of a Binary Tree in a Clone of That Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/find-a-corresponding-node-of-a-binary-tree-in-a-clone-of-that-tree/)

## 思路

在克隆树中做迭代 DFS，找到与 target 值相同的节点并返回。

## GAS 要点

- 显式栈放 .bss，结点 val 偏移 0、left 偏移 8、right 偏移 16。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
