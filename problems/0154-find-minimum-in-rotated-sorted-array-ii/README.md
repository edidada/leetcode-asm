# 154. Find Minimum in Rotated Sorted Array II

[LeetCode](https://leetcode.com/problems/find-minimum-in-rotated-sorted-array-ii/)

## 思路

二分；nums[mid]==nums[hi] 时只能 hi--，最坏退化到 O(n)。

## 复杂度

- 时间 O(log n)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
