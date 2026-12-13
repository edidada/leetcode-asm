# 521. Longest Uncommon Subsequence I

[LeetCode](https://leetcode.com/problems/longest-uncommon-subsequence-i/)

## 思路

两串完全相同时不存在非常见子序列返回 -1；否则较长的那一整串本身就是一个非常见子序列。

## 复杂度

- 时间 O(min(len))，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
