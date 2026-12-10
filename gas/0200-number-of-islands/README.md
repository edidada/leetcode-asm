# 200. Number of Islands（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-islands/)

## 思路

显式栈洪水填充，命中 '1' 就计数并原地改成 '0'。

## GAS 要点

- 栈里存一维下标 i*cols+j，出栈后 divl %ebp 还原行列。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
