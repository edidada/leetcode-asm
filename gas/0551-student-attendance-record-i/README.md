# 551. Student Attendance Record I（GAS 版）

[LeetCode](https://leetcode.com/problems/student-attendance-record-i/)

## 思路

最多一个 'A'，且不能出现连续三个 'L'。

## GAS 要点

- 'A' = 65、'L' = 76，用 cmpb 立即数比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
