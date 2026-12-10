# 1673. Find the Most Competitive Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-most-competitive-subsequence/)

## 思路

单调栈：栈顶大于当前元素且弹出后仍能凑满 k 个时弹出，最后取前 k 个。

## GAS 要点

- 可弹出条件为 (栈大小-1) + 剩余元素数 不小于 k。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(k)
