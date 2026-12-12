# 1334. Find the City With the Smallest Number of Neighbors at a Threshold Distance

[LeetCode](https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/)

## 思路

先用 Floyd–Warshall 求全源最短路：`d[i][j] = min(d[i][j], d[i][k] + d[k][j])`，无边为无穷大。

然后对每个城市统计 `dist[i][j] <= distanceThreshold` 的邻居个数，取最小者；若并列则取编号最大的城市。

## 复杂度

- 时间：O(n^3)，n ≤ 100
- 空间：O(n^2)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
