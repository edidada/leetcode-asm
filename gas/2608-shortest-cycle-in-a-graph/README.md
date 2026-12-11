# 2608. Shortest Cycle in a Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-cycle-in-a-graph/)

## 思路

把边建成 CSR 邻接表。以每个结点为起点做 BFS，记录距离和父结点。遍历邻居时：

- 未访问：记录距离、父结点并入队；
- 已访问且不是父结点：发现一个环，长度为 `dist[u] + dist[v] + 1`，更新最小值。

所有起点中的最小值即答案；没有环返回 `-1`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * (n + m))
- 空间：O(n + m)

