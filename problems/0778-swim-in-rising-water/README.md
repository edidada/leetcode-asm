# 778. Swim in Rising Water

[LeetCode](https://leetcode.com/problems/swim-in-rising-water/)

## 思路

答案单调：水位 t 越大越容易连通，于是二分 t（范围 `0..n²-1`）。判定用 BFS：只允许走高度 ≤ t 的格子，看能否从左上角走到右下角。

## 复杂度

- 时间：O(n² log n²)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。