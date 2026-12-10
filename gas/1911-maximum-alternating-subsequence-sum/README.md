# 1911. Maximum Alternating Subsequence Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-alternating-subsequence-sum/)

## 思路

两个状态 DP：even 表示偶数长度子序列的最大交替和，odd 表示奇数长度。

## GAS 要点

- 转移为 even=max(even, odd+x)、odd=max(odd, even-x)，用 cmovl 单指令取大。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
