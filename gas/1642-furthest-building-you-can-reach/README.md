# 1642. Furthest Building You Can Reach（GAS 版）

[LeetCode](https://leetcode.com/problems/furthest-building-you-can-reach/)

## 思路

梯子应该用在高差最大的地方。做法：把所有正向高度差连同下标收集起来，按高度差降序排序（汇编里手写大顶堆堆排），前 `ladders` 个位置标记为"用梯子"，然后从前往后模拟，遇到没用梯子的爬升就扣砖，砖不够就返回当前位置。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
