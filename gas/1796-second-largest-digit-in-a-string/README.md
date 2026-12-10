# 1796. Second Largest Digit in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/second-largest-digit-in-a-string/)

## 思路

扫描数字字符，维护最大的两个不同数字。

## GAS 要点

- 遇到与最大值相同的数字直接跳过；不存在时两个哨兵都是 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
