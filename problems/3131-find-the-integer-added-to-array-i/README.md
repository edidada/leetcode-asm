# 3131. Find the Integer Added to Array I

[LeetCode](https://leetcode.com/problems/find-the-integer-added-to-array-i/)

## 思路

两个数组的每个元素都加上同一个整数，因此答案等于 `min(nums2) - min(nums1)`，只需各遍历一次求最小值。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
