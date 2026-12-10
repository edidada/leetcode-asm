# 59. Spiral Matrix II（GAS 版）

[LeetCode](https://leetcode.com/problems/spiral-matrix-ii/)

## 思路

边界收缩按螺旋顺序填入 1..n*n。

## GAS 要点

- imull %r13d, %eax 把行列号换算成行主序下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)
