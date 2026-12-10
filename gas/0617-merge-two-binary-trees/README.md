# 617. Merge Two Binary Trees（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-two-binary-trees/)

## 思路

两结点都存在则值相加并递归合并子树，否则返回非空的一边。

## GAS 要点

- 原地把 root2 的值加到 root1，再回写合并后的子树指针。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
