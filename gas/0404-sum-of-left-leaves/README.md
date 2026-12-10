# 404. Sum of Left Leaves（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-left-leaves/)

## 思路

左孩子是叶子时累加其值，否则递归左子树；右子树始终递归。

## GAS 要点

- orq 8/16(%rdi) 一次判断左孩子是否为叶子。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
