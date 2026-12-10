# 1413. Minimum Value to Get Positive Step by Step Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-value-to-get-positive-step-by-step-sum/)

## 思路

维护前缀和及其最小值，答案为 1 减去最小前缀和，且不小于 1。

## GAS 要点

- 最小前缀和初值取 0，这样全正数组也能得到答案 1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
