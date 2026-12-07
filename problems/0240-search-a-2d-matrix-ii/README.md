# 240. Search a 2D Matrix II

[LeetCode](https://leetcode.com/problems/search-a-2d-matrix-ii/)

## 思路

从右上角出发：比目标大就左移一列，比目标小就下移一行，最多走 m+n 步。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
