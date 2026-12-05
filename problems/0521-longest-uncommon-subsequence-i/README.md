# 521. Longest Uncommon Subsequence I

[LeetCode](https://leetcode.com/problems/longest-uncommon-subsequence-i/)

## 思路

两字符串不同时，较长者本身就是最长特殊子序列；相同时无解返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
