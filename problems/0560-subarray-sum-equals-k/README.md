# 560. Subarray Sum Equals K

[LeetCode](https://leetcode.com/problems/subarray-sum-equals-k/)

## 思路

前缀和加开放寻址哈希计数，每次查有多少个历史前缀等于当前前缀减 k。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
