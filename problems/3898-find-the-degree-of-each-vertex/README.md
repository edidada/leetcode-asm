# 3898. Find the Degree of Each Vertex

[LeetCode](https://leetcode.com/problems/find-the-degree-of-each-vertex/)

## 思路

逐行扫描邻接矩阵，统计每行中等于 1 的格子数即为该顶点度数，结果写入静态缓冲区并设置 `*returnSize`。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
