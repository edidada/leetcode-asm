# 2210. Count Hills and Valleys in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/count-hills-and-valleys-in-an-array/)

## 思路

先扫描一遍，把相邻的重复值压缩掉（题目规定相邻相等不算峰谷）。压缩后的
数组里，一个位置是山峰当且仅当它严格大于左右邻居，是山谷当且仅当严格
小于左右邻居。统计这两类位置即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（压缩数组的静态缓冲区）

