# 313. Super Ugly Number

[LeetCode](https://leetcode.com/problems/super-ugly-number/)

## 思路

多指针 DP：`dp[0]=1`，每个质数维护一个指针与其当前候选值，下一项取所有候选的最小值，并把等于该值的指针全部推进（用 64 位乘法避免溢出）。

## 复杂度

- 时间：O(nk)
- 空间：O(n+k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
