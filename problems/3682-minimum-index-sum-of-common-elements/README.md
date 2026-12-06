# 3682. Minimum Index Sum of Common Elements

[LeetCode](https://leetcode.com/problems/minimum-index-sum-of-common-elements/)

## 思路

用下标表记录 nums1 中每个值首次出现的下标，再扫 nums2，取 i+j 的最小值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
