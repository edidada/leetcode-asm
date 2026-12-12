# 3584. Maximum Product of First and Last Elements of a Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-of-first-and-last-elements-of-a-subsequence/)

## 思路

子序列的首尾元素对应原数组中两个不同下标 `i < j`，乘积为 `nums[i] * nums[j]`。从左到右扫描，维护已扫描元素的最小值和最大值；当前元素分别与它们相乘，取最大值即可覆盖正负号的所有情况。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
