# 2249. Count Lattice Points Inside a Circle（GAS 版）

[LeetCode](https://leetcode.com/problems/count-lattice-points-inside-a-circle/)

## 思路

坐标范围很小，直接暴力：对每个圆枚举 `dx, dy ∈ [-r, r]`，用
`dx² + dy² <= r²` 判断点是否在圆内，并在 `301 x 301` 的静态标记表上打点。
坐标加 100 偏移，允许出现负坐标。最后统计标记表里被置位的格子数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(circlesSize * r²)
- 空间：O(1)（固定大小的标记表）

