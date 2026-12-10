# 886. Possible Bipartition

[LeetCode](https://leetcode.com/problems/possible-bipartition/)

## 思路

把“不喜欢”关系建成无向图，逐点 BFS 二染色：起点染 1，邻点染 `3 - 当前色`；若邻点已染色且同色，说明存在奇环，返回 false。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
