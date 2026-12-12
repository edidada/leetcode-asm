# 3243. Shortest Distance After Road Addition Queries I（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-distance-after-road-addition-queries-i/)

## 思路

初始图是链 `0 -> 1 -> ... -> n-1`。每处理一条新查询边 `u -> v`：

1. 把这条有向边加入邻接表；
2. 从 0 开始做一次 BFS，求出到 `n-1` 的最短距离；
3. 记录答案。

由于本题数据范围较小，BFS 足够快。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(queriesSize * (n + queriesSize))
- 空间：O(n + queriesSize)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
