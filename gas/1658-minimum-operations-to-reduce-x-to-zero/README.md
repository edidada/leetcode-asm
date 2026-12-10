# 1658. Minimum Operations to Reduce X to Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-reduce-x-to-zero/)

## 思路

从两端删除等价于保留一段和为 total-x 的连续子数组，求其最大长度，答案为 n 减该长度。

## GAS 要点

- 滑动窗口右端扩张、超过目标和时收缩左端；全程 64 位累加防溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
