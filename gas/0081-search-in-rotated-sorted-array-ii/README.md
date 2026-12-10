# 81. Search in Rotated Sorted Array II（GAS 版）

[LeetCode](https://leetcode.com/problems/search-in-rotated-sorted-array-ii/)

## 思路

二分，端点与中点相等时向中间收缩一格的退化情形。

## GAS 要点

- .Ls2_shrink_lo / .Ls2_shrink_hi 两个分支处理重复值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n) ~ O(n)
- 空间：O(1)
