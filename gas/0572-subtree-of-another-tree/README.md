# 572. Subtree of Another Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/subtree-of-another-tree/)

## 思路

对每个结点做一次结构等价判断，命中即返回，否则递归左右子树。

## GAS 要点

- .Ltree_same 辅助例程递归比较结构与值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(h)
