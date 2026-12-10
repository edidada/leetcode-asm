# 367. Valid Perfect Square（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-perfect-square/)

## 思路

二分查找平方根，平方用 64 位避免溢出。

## GAS 要点

- imulq %r10, %r11 计算 mid^2 后与零扩展的 num 比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
