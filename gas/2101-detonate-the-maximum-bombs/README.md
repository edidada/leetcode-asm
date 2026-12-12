# 2101. Detonate the Maximum Bombs（GAS 版）

[LeetCode](https://leetcode.com/problems/detonate-the-maximum-bombs/)

## 思路

把炸弹看成有向图：`i -> j` 当且仅当 `j` 的圆心落在 `i` 的爆炸圆内，即 `dx²+dy² ≤ r_i²`（64 位比较避免溢出）。

对每个炸弹做一次 BFS 统计可达数量，取最大值。边不显式建图，遍历时按需判定。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
