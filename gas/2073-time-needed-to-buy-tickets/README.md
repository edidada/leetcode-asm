# 2073. Time Needed to Buy Tickets（GAS 版）

[LeetCode](https://leetcode.com/problems/time-needed-to-buy-tickets/)

## 思路

直接模拟排队：每轮每人买一张，第 k 个人买完即结束。

## GAS 要点

- 原地扣减计数；每轮从队首重新扫描。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 答案)
- 空间：O(1)
