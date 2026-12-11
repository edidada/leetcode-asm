# 2192. All Ancestors of a Node in a Directed Acyclic Graph

[LeetCode](https://leetcode.com/problems/all-ancestors-of-a-node-in-a-directed-acyclic-graph/)

## 思路

按拓扑序递推祖先集合：若 `u -> v`，则 `anc[v] |= anc[u] ∪ {u}`。

祖先集合用位集表示（`n ≤ 1000`，每个节点 16 个 64 位字），最后按位号从小到大输出即为升序结果。

## 复杂度

- 时间：O(n·m/64 + n²/64)
- 空间：O(n²/64)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
