# 2316. Count Unreachable Pairs of Nodes in an Undirected Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/count-unreachable-pairs-of-nodes-in-an-undirected-graph/)

## 思路

用并查集把所有边连接起来，得到若干个连通分量。

设当前分量大小为 `s`，还有 `rest` 个节点未处理。这个分量与其余分量之间的不可达点对数为：

```text
s * (rest - s)
```

依次累加每个分量即可。答案可能很大，使用 64 位整数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m α(n))
- 空间：O(n)

