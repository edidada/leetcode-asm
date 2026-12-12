# 3473. Sum of K Subarrays With Length at Least M（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-k-subarrays-with-length-at-least-m/)

## 思路

设 `dp[j][i]` 为前 `i` 个元素中选 `j` 个互不重叠、长度至少为 `m` 的子数组的最大和。

转移时要么不使用第 `i` 个元素，要么让最后一个子数组以 `i` 结尾、起点为 `t`：

`dp[j][i] = max(dp[j][i-1], prefix[i] + max_{t <= i-m}(dp[j-1][t] - prefix[t]))`

扫描 `i` 的同时维护括号里的最大值，用滚动数组把空间降到 O(n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k * n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
