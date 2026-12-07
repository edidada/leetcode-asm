# 3132. Find the Integer Added to Array II

[LeetCode](https://leetcode.com/problems/find-the-integer-added-to-array-ii/)

## 思路

先把 `nums1` 和 `nums2` 排序。删除两个元素后，剩余元素中最小的那个
必定来自 `nums1` 的前三个位置，所以只需枚举 `i = 0,1,2`，
令 `x = nums2[0] - nums1[i]`，再用双指针验证能否最多跳过两个
`nums1` 元素后与 `nums2` 完全匹配。取所有合法 `x` 中最小的一个。

## 复杂度

- 时间：O(n²)，插入排序；n 很小
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
