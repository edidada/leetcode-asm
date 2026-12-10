# 495. Teemo Attacking（GAS 版）

[LeetCode](https://leetcode.com/problems/teemo-attacking/)

## 思路

相邻两次攻击的覆盖取 min(duration, 间隔)，末尾补一个完整 duration。

## GAS 要点

- subl (%rdi,%rcx,4), %r10d 直接算攻击间隔。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
