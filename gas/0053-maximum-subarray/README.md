# 53. Maximum Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-subarray/)

## 思路

Kadane：cur = max(x, cur + x)，同时更新全局最大。

## GAS 要点

- cmpl + cmovl / cmovg 组合替代分支实现取大。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
