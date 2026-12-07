# 2419. Longest Subarray With Maximum Bitwise AND

[LeetCode](https://leetcode.com/problems/longest-subarray-with-maximum-bitwise-and/)

## 思路

子数组按位与的结果不会超过子数组中的最大值，因此最大按位与一定等于整个数组的最大值。先求出最大值，再扫描最长的连续最大值区间。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
