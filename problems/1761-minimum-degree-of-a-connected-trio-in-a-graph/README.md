# 1761. Minimum Degree of a Connected Trio in a Graph

[LeetCode](https://leetcode.com/problems/minimum-degree-of-a-connected-trio-in-a-graph/)

## 思路

用邻接矩阵存无向图，同时统计每个点的度数。枚举所有三元组 `i < j < k`，
如果三个点两两相邻，则删除三条内部边后连接外部的边数为
`deg[i] + deg[j] + deg[k] - 6`，取所有三元组中的最小值。不存在三元组时返回 `-1`。

## 复杂度

- 时间：O(n^3 + m)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
