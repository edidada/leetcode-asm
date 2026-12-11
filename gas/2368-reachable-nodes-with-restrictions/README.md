# 2368. Reachable Nodes With Restrictions（GAS 版）

[LeetCode](https://leetcode.com/problems/reachable-nodes-with-restrictions/)

## 思路

由边表建立邻接表（链式前向星：`head`、`next`、`to` 数组），把受限节点标记为不可访问。

然后从节点 0 开始做迭代 DFS，用显式栈避免递归过深，统计能到达的节点数量。受限节点直接视为已访问，不进入栈。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

