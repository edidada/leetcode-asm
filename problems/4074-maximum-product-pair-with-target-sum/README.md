# 4074. Maximum Product Pair With Target Sum

[LeetCode](https://leetcode.com/problems/maximum-product-pair-with-target-sum/)

## 思路

枚举所有下标对，筛掉不满足和等于 target 或顺序不满足 `nums[i] > nums[j]` 的组合，用 64 位乘积比较保留最大的一对。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
