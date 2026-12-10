# 2091. Removing Minimum and Maximum From Array（GAS 版）

[LeetCode](https://leetcode.com/problems/removing-minimum-and-maximum-from-array/)

## 思路

找到最值与下标后比较三种删法：只从左、只从右、两边各删一部分。

## GAS 要点

- 先把两个下标排成 lo、hi，三种代价分别是 hi+1、n-lo、lo+1+n-hi。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
