# 329. Longest Increasing Path in a Matrix

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：记忆化 DFS。`memo[i][j]` 记录从该格出发的最长递增路径，向四个方向找严格更大的邻居，取最大值加一。
- 复杂度：时间 O(m·n)，空间 O(m·n)。

## 测试

- 两个官方样例均期望 4；单格矩阵期望 1。