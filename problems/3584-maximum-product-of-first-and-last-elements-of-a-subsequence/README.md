# 3584. Maximum Product of First and Last Elements of a Subsequence

[LeetCode](https://leetcode.com/problems/maximum-product-of-first-and-last-elements-of-a-subsequence/)

## 思路

子序列的首尾元素对应原数组中两个不同下标 `i < j`，乘积为 `nums[i] * nums[j]`。从左到右扫描，维护已扫描元素的最小值和最大值；当前元素分别与它们相乘，取最大值即可覆盖正负号的所有情况。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
