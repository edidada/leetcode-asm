# 240. Search a 2D Matrix II（GAS 版）

[LeetCode](https://leetcode.com/problems/search-a-2d-matrix-ii/)

## 思路

从右上角出发的阶梯搜索：偏小下移、偏大左移。

## GAS 要点

- movq (%rdi,%r8,8), %rax 取行指针，再按列下标取元素。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)
