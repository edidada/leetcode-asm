# 2169. Count Operations to Obtain Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/count-operations-to-obtain-zero/)

## 思路

模拟题目描述的过程：只要两个数都非零，就把较大的数减去较小的数，并累加操作次数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(num1 + num2)
- 空间：O(1)

