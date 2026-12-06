# 2249. Count Lattice Points Inside a Circle

[LeetCode](https://leetcode.com/problems/count-lattice-points-inside-a-circle/)

## 思路

坐标范围很小，直接暴力：对每个圆枚举 `dx, dy ∈ [-r, r]`，用
`dx² + dy² <= r²` 判断点是否在圆内，并在 `301 x 301` 的静态标记表上打点。
坐标加 100 偏移，允许出现负坐标。最后统计标记表里被置位的格子数。

## 复杂度

- 时间：O(circlesSize * r²)
- 空间：O(1)（固定大小的标记表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
