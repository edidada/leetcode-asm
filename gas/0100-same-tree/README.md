# 100. Same Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/same-tree/)

## 思路

先比较指针与结点值，再递归比较左右子树。

## GAS 要点

- cmpq %rsi, %rdi 一次判掉同为 NULL 或同一结点的情况。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
