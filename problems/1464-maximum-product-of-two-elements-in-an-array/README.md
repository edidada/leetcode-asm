# 1464. Maximum Product of Two Elements in an Array

[LeetCode](https://leetcode.com/problems/maximum-product-of-two-elements-in-an-array/)

## 思路

要使 `(nums[i] - 1) * (nums[j] - 1)` 最大，只需选出数组中最大的两个数。遍历一次维护最大值和次大值即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
