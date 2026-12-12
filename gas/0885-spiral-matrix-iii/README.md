# 885. Spiral Matrix III（GAS 版）

[LeetCode](https://leetcode.com/problems/spiral-matrix-iii/)

## 思路

从起点开始螺旋前进，步长序列为 `1,1,2,2,3,3,…`，每段走完顺时针换向。每走一步若落在网格内就收进答案，直到收满 `rows*cols` 个点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((rows·cols)²) 最坏（越界步按边长增长，实际 O(max(rows,cols)²)）
- 空间：O(rows·cols)
