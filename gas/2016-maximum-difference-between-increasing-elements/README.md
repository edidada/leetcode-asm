# 2016. Maximum Difference Between Increasing Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-difference-between-increasing-elements/)

## 思路

维护扫描到的最小值，用当前值减它更新最大差值；不存在则返回 -1。

## GAS 要点

- 当前值不大于最小值时只更新最小值，差值保持 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
