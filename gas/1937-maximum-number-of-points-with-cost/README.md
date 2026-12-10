# 1937. Maximum Number of Points with Cost（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-points-with-cost/)

## 思路

逐行 DP，对上一行分别做左右两趟 best=max(best-1, dp[j])，再与本行分数相加。

## GAS 要点

- 两行滚动数组；负无穷用 0xF21F494C589C0000 表示。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)
