# 1798. Maximum Number of Consecutive Values You Can Make（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-consecutive-values-you-can-make/)

## 思路

升序处理硬币，维护可连续构造区间 [0, reach]：硬币不大于 reach+1 时区间扩展，否则出现断层。

## GAS 要点

- 硬币值不超过 40000 用计数排序；答案是 reach+1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
