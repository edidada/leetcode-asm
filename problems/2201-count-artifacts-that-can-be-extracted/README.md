# 2201. Count Artifacts That Can Be Extracted

[LeetCode](https://leetcode.com/problems/count-artifacts-that-can-be-extracted/)

## 思路

`n <= 1000`，可以在 `(n+1) x (n+1)` 的静态网格上把被挖开的格子标 1，
再做一次二维前缀和。之后对每个矩形 artifact 用四个前缀和 O(1) 求出
其中被挖的格子数，等于矩形面积就说明整块都能被提取。

## 复杂度

- 时间：O(n² + digSize + artifactsSize)
- 空间：O(n²) 静态内存

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
