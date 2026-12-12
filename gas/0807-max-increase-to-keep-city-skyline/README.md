# 807. Max Increase to Keep City Skyline（GAS 版）

[LeetCode](https://leetcode.com/problems/max-increase-to-keep-city-skyline/)

## 思路

先求每行、每列的最大值；每个格子最高可到 `min(rowMax, colMax)`，累加所有差值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

