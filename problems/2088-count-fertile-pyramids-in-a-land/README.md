# 2088. Count Fertile Pyramids in a Land

[LeetCode](https://leetcode.com/problems/count-fertile-pyramids-in-a-land/)

## 思路

设 `f[i][j]` 为以 `(i,j)` 为顶点的金字塔高度（覆盖的行数）。正金字塔从底向上做 DP：

`f[i][j] = 1 + min(f[i+1][j-1], f[i+1][j], f[i+1][j+1])`

倒金字塔从上向下用同样的递推。每个顶点贡献 `f[i][j] - 1` 个高度大于 1 的金字塔，两遍求和即为答案。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
