# 938. Range Sum of BST（GAS 版）

[LeetCode](https://leetcode.com/problems/range-sum-of-bst/)

## 思路

利用 BST 性质剪枝：小于 low 只走右子树，大于 high 只走左子树，否则累加并两侧递归。

## GAS 要点

- 剪枝分支用尾跳转 jmp 复用同一例程，无需额外栈帧。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
