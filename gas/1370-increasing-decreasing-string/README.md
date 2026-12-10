# 1370. Increasing Decreasing String（GAS 版）

[LeetCode](https://leetcode.com/problems/increasing-decreasing-string/)

## 思路

统计 26 个字母的出现次数，反复从小到大取一遍、再从大到小取一遍，直到用完。

## GAS 要点

- 用剩余字符数控制外层循环；每取一个字符就把计数减一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26*轮数)
- 空间：O(n)
