# 521. Longest Uncommon Subsequence I（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-uncommon-subsequence-i/)

## 思路

两串不同则较长者本身即答案，相同则返回 -1。

## GAS 要点

- 逐字节比较两串，不同时再分别求长度取较大者。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)
