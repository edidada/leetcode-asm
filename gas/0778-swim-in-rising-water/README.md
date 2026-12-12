# 778. Swim in Rising Water（GAS 版）

[LeetCode](https://leetcode.com/problems/swim-in-rising-water/)

## 思路

答案单调：水位 t 越大越容易连通，于是二分 t（范围 `0..n²-1`）。判定用 BFS：只允许走高度 ≤ t 的格子，看能否从左上角走到右下角。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log n²)
- 空间：O(n²)

