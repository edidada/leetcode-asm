# 507. Perfect Number（GAS 版）

[LeetCode](https://leetcode.com/problems/perfect-number/)

## 思路

枚举到 sqrt(num) 累加所有真因子（完全平方数只加一次）。

## GAS 要点

- imull 求 d*d 控制循环上界。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)
