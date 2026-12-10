# 442. Find All Duplicates in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-all-duplicates-in-an-array/)

## 思路

值 v 映射到下标 v-1 并用负号打标记，再次命中标记即为重复值。

## GAS 要点

- sarl \ 取符号位实现取绝对值，结果写静态数组。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
