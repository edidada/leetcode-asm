# 892. Surface Area of 3D Shapes（GAS 版）

[LeetCode](https://leetcode.com/problems/surface-area-of-3d-shapes/)

## 思路

每个高为 h 的柱子独自贡献 `2 + 4h` 个面（上下各 1，四周各 h）。相邻两柱贴合的面被遮住 `2*min(h1,h2)`，只统计右邻和下邻各一次，累加后即为总表面积。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)
