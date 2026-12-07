# 2799. Count Complete Subarrays in an Array

[LeetCode](https://leetcode.com/problems/count-complete-subarrays-in-an-array/)

## 思路

先统计整个数组有多少种不同元素，记为 `D`。然后用滑动窗口统计包含全部 `D` 种元素的子数组：右端不断扩展，当窗口满足条件时，所有以当前左端开头、右端不小于当前右端的子数组都合法，共有 `n - right` 个；随后左端右移，直到窗口不再完整。

## 复杂度

- 时间：O(n + V)，V 为值域大小
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
