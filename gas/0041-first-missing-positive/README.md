# 41. First Missing Positive（GAS 版）

[LeetCode](https://leetcode.com/problems/first-missing-positive/)

## 思路

先把 1..n 范围内的值交换归位，再扫描第一个错位处。

## GAS 要点

- 交换后回到同一下标重新检查；(%rdi,%r8,4) 同时用两个下标寄存器寻址。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
