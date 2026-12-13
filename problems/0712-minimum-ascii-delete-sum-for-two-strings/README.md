# 712. Minimum ASCII Delete Sum for Two Strings

[LeetCode](https://leetcode.com/problems/minimum-ascii-delete-sum-for-two-strings/)

## 思路

二维 DP：`dp[i][j]` 表示把 `s1[0..i)` 与 `s2[0..j)` 变成相同串的最小删除 ASCII 和。字符相等时继承左上角，否则在两边的「删掉一个字符」方案里取小。

## 复杂度

- 时间 O(n·m)，空间 O(n·m)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
