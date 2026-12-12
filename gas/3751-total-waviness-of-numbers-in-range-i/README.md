# 3751. Total Waviness of Numbers in Range I（GAS 版）

[LeetCode](https://leetcode.com/problems/total-waviness-of-numbers-in-range-i/)

## 思路

数最大 1e5，直接逐个枚举。把十进制各位拆出来，对每个非首尾数字判断是否严格大于或严格小于左右邻居，累加峰谷个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((num2-num1) log)
- 空间：O(log)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
