# 3755. Find Maximum Balanced XOR Subarray Length

[LeetCode](https://leetcode.com/problems/find-maximum-balanced-xor-subarray-length/)

## 思路

子数组异或为 0 且偶数个数等于奇数个数，等价于两个前缀的（异或值, 偶减奇差值）完全相同。从头扫，把每对 (前缀异或, 差值) 第一次出现的位置记进哈希表，后面遇到相同的就得到一个候选长度，取最大。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
