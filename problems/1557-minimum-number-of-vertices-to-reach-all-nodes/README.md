# 1557. Minimum Number of Vertices to Reach All Nodes

[LeetCode](https://leetcode.com/problems/minimum-number-of-vertices-to-reach-all-nodes/)

## 思路

任何入度大于 0 的节点都可以由别的节点到达，因此不必作为起点；
而入度为 0 的节点没有入边，必须作为起点。统计所有节点的入度，
收集入度为 0 的节点即可。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
