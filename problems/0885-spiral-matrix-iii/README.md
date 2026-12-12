# 885. Spiral Matrix III

[LeetCode](https://leetcode.com/problems/spiral-matrix-iii/)

## 思路

从起点开始螺旋前进，步长序列为 `1,1,2,2,3,3,…`，每段走完顺时针换向。每走一步若落在网格内就收进答案，直到收满 `rows*cols` 个点。

## 复杂度

- 时间：O((rows·cols)²) 最坏（越界步按边长增长，实际 O(max(rows,cols)²)）
- 空间：O(rows·cols)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
