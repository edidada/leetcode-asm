# 3239. Minimum Number of Flips to Make Binary Grid Palindromic I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-make-binary-grid-palindromic-i/)

## 思路

分别计算两种方案的代价，取较小值：

1. 让每一行回文：对每行比较 `grid[i][j]` 与 `grid[i][n-1-j]`，
   不同的对数就是需要的翻转次数；
2. 让每一列回文：对每列比较 `grid[i][j]` 与 `grid[m-1-i][j]`。

因为每对格子只需翻转其中一个，所以每个不匹配对贡献 1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
