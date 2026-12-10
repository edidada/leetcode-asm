# 326. Power of Three（GAS 版）

[LeetCode](https://leetcode.com/problems/power-of-three/)

## 思路

不断除以 3，最后判断是否为 1。

## GAS 要点

- divl 求商与余数，余数非零立即返回 false。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
