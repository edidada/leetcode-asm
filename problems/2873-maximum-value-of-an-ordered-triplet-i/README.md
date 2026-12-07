# 2873. Maximum Value of an Ordered Triplet I

[LeetCode](https://leetcode.com/problems/maximum-value-of-an-ordered-triplet-i/)

## 思路

直接枚举所有满足 `i < j < k` 的三元组，计算 `(nums[i] - nums[j]) * nums[k]` 并取最大值。乘积可能超过 32 位，需要用 64 位有符号运算。若所有值都不大于 0，返回 0。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
