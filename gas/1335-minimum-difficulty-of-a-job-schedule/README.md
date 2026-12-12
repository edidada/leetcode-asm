# 1335. Minimum Difficulty of a Job Schedule（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-difficulty-of-a-job-schedule/)

## 思路

`dp[j][i]` 表示把前 `i` 个任务安排到前 `j` 天的最小难度和。每天至少一个任务，且当天的难度是当天任务难度的最大值：

`dp[j][i] = min_{p} ( dp[j-1][p] + max(a[p..i-1]) )`

内层从右往左枚举 `p` 顺便维护后缀最大值，省掉一次扫描。`n < d` 直接返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d n^2)
- 空间：O(d n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
