# 2088. Count Fertile Pyramids in a Land（GAS 版）

[LeetCode](https://leetcode.com/problems/count-fertile-pyramids-in-a-land/)

## 思路

DP 求以每格为顶点的金字塔高度：正金字塔自底向上、倒金字塔自上而下各做一遍，累加高度减一。

## GAS 要点

- 高度取下一行三个相邻高度的最小值加一；边界格高度固定为 1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
