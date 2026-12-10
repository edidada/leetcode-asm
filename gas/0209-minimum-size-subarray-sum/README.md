# 209. Minimum Size Subarray Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-size-subarray-sum/)

## 思路

滑动窗口：右端扩张，满足条件后左端收缩并记录最短长度。

## GAS 要点

- best 初值 0x7fffffff，结束时判断是否仍为初值以返回 0。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
