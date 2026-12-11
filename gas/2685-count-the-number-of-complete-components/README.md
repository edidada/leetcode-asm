# 2685. Count the Number of Complete Components（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-complete-components/)

## 思路

用并查集合并所有边。合并完成后统计每个连通分量的：

- 顶点数 `v`（每个结点 `find` 一次后累加到根）；
- 边数 `e`（每条边 `find` 一次后累加到根）。

完全分量满足 `e = v * (v - 1) / 2`，统计满足条件的分量个数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + m) α(n))
- 空间：O(n)

