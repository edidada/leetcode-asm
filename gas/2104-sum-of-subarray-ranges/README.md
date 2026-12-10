# 2104. Sum of Subarray Ranges（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-subarray-ranges/)

## 思路

枚举所有子数组，扩展时维护当前最小值和最大值，累加最大值减最小值。

## GAS 要点

- 每个起点重置最值；差值转 64 位后累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
