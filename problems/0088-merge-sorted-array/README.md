# 88. Merge Sorted Array

[LeetCode](https://leetcode.com/problems/merge-sorted-array/)

## 思路

从两个数组末尾向前归并，避免覆盖 nums1 中尚未处理的元素。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
