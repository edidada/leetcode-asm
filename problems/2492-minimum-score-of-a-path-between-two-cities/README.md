# 2492. Minimum Score of a Path Between Two Cities

[LeetCode](https://leetcode.com/problems/minimum-score-of-a-path-between-two-cities/)

## 思路

路径可以重复经过城市和道路，因此城市 1 所在连通分量中的任意一条边都可以
通过往返绕行纳入路径。答案就是该连通分量内最小的边权。

从城市 1 开始 BFS，遍历所有可达节点，同时更新它们相邻边权的最小值。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
