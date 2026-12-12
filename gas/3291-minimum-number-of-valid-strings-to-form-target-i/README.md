# 3291. Minimum Number of Valid Strings to Form Target I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-valid-strings-to-form-target-i/)

## 思路

dp[i] 表示拼出 target 前 i 个字符的最少字符串数。对每个可达的 i，先求所有 words 与 target[i..] 的最长公共前缀长度的最大值 best（合法串可以是任意前缀），然后用 dp[i]+1 去更新 dp[i+1..i+best]。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * sum|word|)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
