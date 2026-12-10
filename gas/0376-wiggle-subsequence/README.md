# 376. Wiggle Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/wiggle-subsequence/)

## 思路

贪心双计数：up / down 在符号翻转时增长。

## GAS 要点

- 比较相邻元素后用 cmov 风格的条件跳转更新两个计数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
