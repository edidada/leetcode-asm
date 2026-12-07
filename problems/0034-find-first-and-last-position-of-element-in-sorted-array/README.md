# 34. Find First and Last Position of Element in Sorted Array

[LeetCode](https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/)

## 思路

两次二分：一次找左边界，一次找右边界。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
