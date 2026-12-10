# 74. Search a 2D Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/search-a-2d-matrix/)

## 思路

按行主序展平后二分查找。

## GAS 要点

- divl %esi 以 edx:eax 做无符号除法，商为行号、余数为列号。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log(m*n))
- 空间：O(1)
