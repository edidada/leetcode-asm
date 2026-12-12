# 787. Cheapest Flights Within K Stops（GAS 版）

[LeetCode](https://leetcode.com/problems/cheapest-flights-within-k-stops/)

## 思路

Bellman-Ford 而非 Dijkstra：因为步数受限。`d1` 由 `d0` 松弛所有边得到，重复 `k+1` 轮，则路径最多使用 `k+1` 条边（即中转 `k` 次）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k·E)
- 空间：O(n)

