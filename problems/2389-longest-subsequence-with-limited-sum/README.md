# 2389. Longest Subsequence With Limited Sum

[LeetCode](https://leetcode.com/problems/longest-subsequence-with-limited-sum/)

## 思路

nums 升序排序后做前缀和，每个查询在前缀和上二分出不超过查询值的最大长度。

## 复杂度

- 时间：O((n+m) log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
