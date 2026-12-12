# 3047. Find the Largest Area of Square Inside Two Rectangles（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-largest-area-of-square-inside-two-rectangles/)

## 思路

对每一对矩形求交集：宽是 `min(右x) - max(左x)`，高是 `min(上y) - max(下y)`，正方形边长取两者较小值。记录所有矩形对里的最大边长 best，答案就是 `best * best`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

