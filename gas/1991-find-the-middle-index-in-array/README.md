# 1991. Find the Middle Index in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-middle-index-in-array/)

## 思路

先求总和，再从左向右维护左侧和，判断右侧和是否与左侧和相等。

## GAS 要点

- 右侧和等于总和减左侧和再减当前元素；找不到返回 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
