# 28. Find the Index of the First Occurrence in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-index-of-the-first-occurrence-in-a-string/)

## 思路

枚举起点做暴力匹配，needle 为空时返回 0。

## GAS 要点

- leaq (%rcx,%r8), %r10 组合起点与偏移后按字节比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)
