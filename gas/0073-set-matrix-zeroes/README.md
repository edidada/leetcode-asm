# 73. Set Matrix Zeroes（GAS 版）

[LeetCode](https://leetcode.com/problems/set-matrix-zeroes/)

## 思路

用首行首列做清零标记，另用两个标志位记录首行/首列本身。

## GAS 要点

- movq (%rdi,%rcx,8), %r10 取行指针后按列写 0。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)
