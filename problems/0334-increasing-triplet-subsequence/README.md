# 334. Increasing Triplet Subsequence

[LeetCode](https://leetcode.com/problems/increasing-triplet-subsequence/)

## 思路

持续维护最小值和次小值，出现比次小值更大的数即存在三元组。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
