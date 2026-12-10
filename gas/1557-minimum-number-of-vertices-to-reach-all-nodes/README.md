# 1557. Minimum Number of Vertices to Reach All Nodes（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-vertices-to-reach-all-nodes/)

## 思路

答案就是所有入度为 0 的节点：它们必须作为起点，且从它们出发可以到达其余节点。

## GAS 要点

- 只需统计每条边终点的入度，再顺序收集入度为 0 的节点。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + e)
- 空间：O(n)
