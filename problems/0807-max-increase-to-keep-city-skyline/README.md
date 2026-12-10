# 807. Max Increase to Keep City Skyline

[LeetCode](https://leetcode.com/problems/max-increase-to-keep-city-skyline/)

## 思路

先求每行、每列的最大值；每个格子最高可到 `min(rowMax, colMax)`，累加所有差值即可。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
