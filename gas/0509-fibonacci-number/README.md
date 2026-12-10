# 509. Fibonacci Number（GAS 版）

[LeetCode](https://leetcode.com/problems/fibonacci-number/)

## 思路

迭代计算，只保留相邻两项。

## GAS 要点

- leal (%rax,%rdx), %r8d 一次得到两项之和。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
