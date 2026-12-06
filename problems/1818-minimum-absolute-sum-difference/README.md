# 1818. Minimum Absolute Sum Difference

[LeetCode](https://leetcode.com/problems/minimum-absolute-sum-difference/)

## 思路

先求出不替换时的绝对差总和。将 `nums1` 排序，对每个位置 `i` 在有序数组中二分查找最接近 `nums2[i]` 的元素，计算用该元素替换 `nums1[i]` 能减少的差值。所有位置中收益最大的一次替换即为答案，最后对 `1e9+7` 取模。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
