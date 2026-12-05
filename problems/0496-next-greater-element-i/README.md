# 496. Next Greater Element I

[LeetCode](https://leetcode.com/problems/next-greater-element-i/)

## 思路

对 nums1 的每个元素，在 nums2 中找到它并向右找第一个更大的值。

## 复杂度

- 时间：O(n·m)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
