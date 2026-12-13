# 718. Maximum Length of Repeated Subarray

[LeetCode](https://leetcode.com/problems/maximum-length-of-repeated-subarray/)

## 思路

经典最长公共子串 DP，用两行滚动数组：字符（元素）相等时 `dp[j] = prev[j-1] + 1`，否则清零，过程中取最大值。

## 复杂度

- 时间 O(n·m)，空间 O(m)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
