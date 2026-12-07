# 2608. Shortest Cycle in a Graph

[LeetCode](https://leetcode.com/problems/shortest-cycle-in-a-graph/)

## 思路

把边建成 CSR 邻接表。以每个结点为起点做 BFS，记录距离和父结点。遍历邻居时：

- 未访问：记录距离、父结点并入队；
- 已访问且不是父结点：发现一个环，长度为 `dist[u] + dist[v] + 1`，更新最小值。

所有起点中的最小值即答案；没有环返回 `-1`。

## 复杂度

- 时间：O(n * (n + m))
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
