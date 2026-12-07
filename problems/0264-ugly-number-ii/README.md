# 264. Ugly Number II

[LeetCode](https://leetcode.com/problems/ugly-number-ii/)

## 思路

三指针 DP：下一个丑数必是 dp[i2]*2、dp[i3]*3、dp[i5]*5 的最小值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
