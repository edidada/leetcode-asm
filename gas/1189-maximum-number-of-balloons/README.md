# 1189. Maximum Number of Balloons（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-balloons/)

## 思路

答案为 b、a、n 计数与 l、o 计数一半中的最小值。

## GAS 要点

- 计数表 128 项，直接用字符 ASCII 作字节偏移（如 392 = 98*4）。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
