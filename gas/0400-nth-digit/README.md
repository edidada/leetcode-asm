# 400. Nth Digit（GAS 版）

[LeetCode](https://leetcode.com/problems/nth-digit/)

## 思路

先定位 n 落在几位数区间，再算出具体数字与偏移，最后取出该位数。

## GAS 要点

- 全程 64 位除法 divq，避免大 n 溢出。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
