# 1399. Count Largest Group（GAS 版）

[LeetCode](https://leetcode.com/problems/count-largest-group/)

## 思路

统计 1..n 每个数的数位和并分组，求元素最多的组有多少个。

## GAS 要点

- 数位和最大 36，计数表只需 37 项；先求最大组大小再数组数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
