# 2477. Minimum Fuel Cost to Report to the Capital（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-fuel-cost-to-report-to-the-capital/)

## 思路

把道路看成以 0 号城市为根的无向树。先建邻接表，用 BFS 求出每个节点的父节点
和遍历顺序；再按 BFS 逆序自底向上合并子树大小。

对每个非根节点 `u`，从 `u` 出发前往父节点的车辆数为
`ceil(size[u] / seats)`，把该值累加即为最小耗油量。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

