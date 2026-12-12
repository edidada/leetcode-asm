# 1334. Find the City With the Smallest Number of Neighbors at a Threshold Distance（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/)

## 思路

先用 Floyd–Warshall 求全源最短路：`d[i][j] = min(d[i][j], d[i][k] + d[k][j])`，无边为无穷大。

然后对每个城市统计 `dist[i][j] <= distanceThreshold` 的邻居个数，取最小者；若并列则取编号最大的城市。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^3)，n ≤ 100
- 空间：O(n^2)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
