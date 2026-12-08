# 3195. Find the Minimum Area to Cover All Ones I

[LeetCode](https://leetcode.com/problems/find-the-minimum-area-to-cover-all-ones-i/)

## 思路

扫描整个矩阵，记录所有值为 1 的格子的最小/最大行和最小/最大列。包围盒面积就是 `(maxRow - minRow + 1) * (maxCol - minCol + 1)`。

## 复杂度

- 时间：O(mn)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
