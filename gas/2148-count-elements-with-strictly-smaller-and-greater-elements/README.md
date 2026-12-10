# 2148. Count Elements With Strictly Smaller and Greater Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/count-elements-with-strictly-smaller-and-greater-elements/)

## 思路

一个元素同时存在严格更小和严格更大的元素，当且仅当它既不等于数组最小值也不等于数组最大值。先扫描一遍求 min/max，再扫描一遍计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

