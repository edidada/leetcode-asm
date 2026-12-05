# 1252. Cells with Odd Values in a Matrix

[LeetCode](https://leetcode.com/problems/cells-with-odd-values-in-a-matrix/)

## 思路

由于 `m, n <= 50`，直接开一个 `50 x 50` 的静态字节矩阵，按 `indices` 对整行、整列加一，最后统计值为奇数的格子数量。

## 复杂度

- 时间：O(indicesSize * (m + n) + m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
