# 2849. Determine if a Cell Is Reachable at a Given Time（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-if-a-cell-is-reachable-at-a-given-time/)

## 思路

每秒可以走八邻域，所以从 `(sx, sy)` 到 `(fx, fy)` 的最少步数是切比雪夫距离 `max(|dx|, |dy|)`，比它更多的步数都可以通过来回走凑出来。

唯一例外是起点等于终点：步数必须是 0 或 ≥ 2，因为必须每秒移动一格，不能在原地停留 1 秒。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
