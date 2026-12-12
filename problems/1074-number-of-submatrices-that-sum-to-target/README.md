# 1074. Number of Submatrices That Sum to Target

[LeetCode](https://leetcode.com/problems/number-of-submatrices-that-sum-to-target/)

## 思路

把二维压成一维：

1. 枚举上边界 `top`，清零 `colsum`。
2. 让下边界 `bot` 从 `top` 往下走，每次把该行累进 `colsum`。
3. 此时 `colsum[0..n)` 里任一连续段的和就是对应子矩阵的和。对 `colsum` 求前缀和，再双重枚举区间端点，`pre[j] - pre[i] == target` 就计数。

## 复杂度

- 时间：O(m² · n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。