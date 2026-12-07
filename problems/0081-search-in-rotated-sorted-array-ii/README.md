# 81. Search in Rotated Sorted Array II

[LeetCode](https://leetcode.com/problems/search-in-rotated-sorted-array-ii/)

## 思路

二分查找，遇到左右端点与中点相等的重复值就向内收缩一格。

## 复杂度

- 时间：O(log n) 平均
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
