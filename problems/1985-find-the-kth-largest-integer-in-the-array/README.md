# 1985. Find the Kth Largest Integer in the Array

[LeetCode](https://leetcode.com/problems/find-the-kth-largest-integer-in-the-array/)

## 思路

这些整数可能有上百位，不能直接转成整数。先把字符串按数值排序：长度更长的数更大，长度相同时逐字符比较。排序后第 k 大的数位于下标 `numsSize - k`。

## 复杂度

- 时间：O(n log n × L)，L 为字符串长度
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
