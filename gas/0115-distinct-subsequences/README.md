# 115. Distinct Subsequences

[LeetCode](https://leetcode.com/problems/distinct-subsequences/)

## 思路

一维 DP。`dp[j]` 表示用 `s` 的前缀匹配 `t` 前 `j` 个字符的方案数，初值 `dp[0]=1`。对 `s` 的每个字符，`j` 从 `len(t)` 倒序扫到 1，若 `t[j-1]` 与当前字符相同则 `dp[j] += dp[j-1]`；倒序保证每层只用上一轮的值。

## 复杂度

- 时间 O(n) 至 O(n·h)，空间 O(h) 递归栈或 O(|t|) DP

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
