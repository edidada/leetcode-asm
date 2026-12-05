# 1572. Matrix Diagonal Sum

[LeetCode](https://leetcode.com/problems/matrix-diagonal-sum/)

## 思路

一次遍历同时累加主对角线 `mat[i][i]` 与副对角线 `mat[i][n-1-i]`。当矩阵阶数为奇数时，中心元素被加了两次，最后减去 `mat[n/2][n/2]`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
