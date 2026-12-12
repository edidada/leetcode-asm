# 3898. Find the Degree of Each Vertex（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-degree-of-each-vertex/)

## 思路

逐行扫描邻接矩阵，统计每行中等于 1 的格子数即为该顶点度数，结果写入静态缓冲区并设置 `*returnSize`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
