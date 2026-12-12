# 931. Minimum Falling Path Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-falling-path-sum/)

## 思路

自底向上滚动 DP：`dp[j]` 表示从最后一行走到当前行第 j 列的最小路径和，`dp_new[j] = matrix[i][j] + min(dp[j-1], dp[j], dp[j+1])`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
