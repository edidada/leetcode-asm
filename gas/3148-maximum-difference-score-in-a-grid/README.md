# 3148. Maximum Difference Score in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-difference-score-in-a-grid/)

## 思路

路径只能向右或向下，因此终点 (r,c) 的可行起点是它左上区域内的任意格子。
对每个终点，用该区域的最小值作为起点可以得到最大差值。用一维数组 `mn[c]`
维护上方各行前缀的最小值，再用 `left` 维护当前行左侧的最小值即可在线计算。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(n)

