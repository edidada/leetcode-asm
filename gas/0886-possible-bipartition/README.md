# 886. Possible Bipartition（GAS 版）

[LeetCode](https://leetcode.com/problems/possible-bipartition/)

## 思路

把“不喜欢”关系建成无向图，逐点 BFS 二染色：起点染 1，邻点染 `3 - 当前色`；若邻点已染色且同色，说明存在奇环，返回 false。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)
