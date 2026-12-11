# 2419. Longest Subarray With Maximum Bitwise AND（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-subarray-with-maximum-bitwise-and/)

## 思路

子数组按位与的结果不会超过子数组中的最大值，因此最大按位与一定等于整个数组的最大值。先求出最大值，再扫描最长的连续最大值区间。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

