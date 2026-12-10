# 697. Degree of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/degree-of-an-array/)

## 思路

记录每个值的次数与首末位置，找度数最大的最短子数组。

## GAS 要点

- 三张静态表分别存 first/count/last，-1 表示未出现。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
