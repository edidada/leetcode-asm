# 3195. Find the Minimum Area to Cover All Ones I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-minimum-area-to-cover-all-ones-i/)

## 思路

扫描整个矩阵，记录所有值为 1 的格子的最小/最大行和最小/最大列。包围盒面积就是 `(maxRow - minRow + 1) * (maxCol - minCol + 1)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(1)

