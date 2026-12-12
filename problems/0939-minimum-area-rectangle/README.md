# 939. Minimum Area Rectangle

[LeetCode](https://leetcode.com/problems/minimum-area-rectangle/)

## 思路

枚举所有「x、y 都不相同」的点对作为矩形对角线，再线性扫描点集确认另外两个角点存在；面积取 `|Δx|·|Δy|` 的最小值，找不到返回 0。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
