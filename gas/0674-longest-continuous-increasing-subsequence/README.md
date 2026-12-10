# 674. Longest Continuous Increasing Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-continuous-increasing-subsequence/)

## 思路

一次扫描，维护当前连续递增长度与最大长度。

## GAS 要点

- cmpl -4(%rdi,%rcx,4), %r8d 与前一个元素比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
