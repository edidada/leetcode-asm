# 930. Binary Subarrays With Sum

[LeetCode](https://leetcode.com/problems/binary-subarrays-with-sum/)

## 思路

前缀和落在 `0..n` 范围内：统计每个前缀和值出现次数，则 `sum = goal` 的子数组数为 `Σ cnt[s] * cnt[s+goal]`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
