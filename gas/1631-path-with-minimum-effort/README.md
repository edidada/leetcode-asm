# 1631. Path With Minimum Effort（GAS 版）

[LeetCode](https://leetcode.com/problems/path-with-minimum-effort/)

## 思路

答案单调：若阈值 `D` 下能从左上走到右下，则任何更大的阈值也可以。于是在 `[0, 10^6]` 上二分 `D`，每次用 BFS 判断只走高度差 ≤ D 的边能否连通起点终点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(rows·cols·log(1e6))
- 空间：O(rows·cols)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
