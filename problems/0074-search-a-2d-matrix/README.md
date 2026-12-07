# 74. Search a 2D Matrix

[LeetCode](https://leetcode.com/problems/search-a-2d-matrix/)

## 思路

整个矩阵按行展开是有序的，直接在 m*n 个位置上做二分查找，再用除法换成行列下标。

## 复杂度

- 时间：O(log(m*n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
