# 1175. Prime Arrangements（GAS 版）

[LeetCode](https://leetcode.com/problems/prime-arrangements/)

## 思路

统计 1..n 中质数个数 p，答案为 p! * (n-p)! mod 1e9+7。

## GAS 要点

- 试除到 sqrt 判质数；阶乘用 64 位乘后 divq 取模。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n sqrt n)
- 空间：O(1)
