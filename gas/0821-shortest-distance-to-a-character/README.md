# 821. Shortest Distance to a Character（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-distance-to-a-character/)

## 思路

先从左向右记录最近目标字符距离，再从右向左取更小值。

## GAS 要点

- 两趟扫描共用同一结果数组，cmovl 取较小值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
