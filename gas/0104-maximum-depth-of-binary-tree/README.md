# 104. Maximum Depth of Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-depth-of-binary-tree/)

## 思路

递归求左右子树深度，返回 1 + max(left, right)。

## GAS 要点

- 递归前后 pushq/popq 保存结点指针，subq \ 保持 16 字节栈对齐。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
