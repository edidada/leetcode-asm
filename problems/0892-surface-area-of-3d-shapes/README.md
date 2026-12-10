# 892. Surface Area of 3D Shapes

[LeetCode](https://leetcode.com/problems/surface-area-of-3d-shapes/)

## 思路

每个高为 h 的柱子独自贡献 `2 + 4h` 个面（上下各 1，四周各 h）。相邻两柱贴合的面被遮住 `2*min(h1,h2)`，只统计右邻和下邻各一次，累加后即为总表面积。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
