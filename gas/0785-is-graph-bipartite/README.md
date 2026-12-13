# 785. Is Graph Bipartite?

[LeetCode](https://leetcode.com/problems/is-graph-bipartite/)

## 思路

二染色。对每个未染色点从其自身开始 BFS，把邻点染成与当前点相反的颜色。若某邻点已染色且颜色相同，则图不是二分图。

## 复杂度

- 时间 O(V+E)，空间 O(V)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
