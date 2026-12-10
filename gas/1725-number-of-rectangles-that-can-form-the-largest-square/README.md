# 1725. Number of Rectangles That Can Form the Largest Square（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-rectangles-that-can-form-the-largest-square/)

## 思路

每个矩形能形成的最大正方形边长为两边的较小值，统计最大边长出现的次数。

## GAS 要点

- cmovg 一次取到较小边；边长更大则重置计数，相等则累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
