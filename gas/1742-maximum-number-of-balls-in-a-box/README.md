# 1742. Maximum Number of Balls in a Box（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-balls-in-a-box/)

## 思路

统计每个盒子（球编号的数位和）中的球数，返回最大值。

## GAS 要点

- 数位和用除 10 循环累加；盒子上限 46，计数表只有 128 项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((high-low) log high)
- 空间：O(1)
