# 1450. Number of Students Doing Homework at a Given Time（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-students-doing-homework-at-a-given-time/)

## 思路

统计满足 startTime[i] 不大于 queryTime 且 queryTime 不大于 endTime[i] 的学生人数。

## GAS 要点

- 两个区间判断各用一次比较加条件跳转，命中才累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
