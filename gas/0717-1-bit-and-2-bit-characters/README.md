# 717. 1-bit and 2-bit Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/1-bit-and-2-bit-characters/)

## 思路

从前往后按编码规则跳转，判断最后一位是否单独成字符。

## GAS 要点

- 遇到 1 则跳两格，遇到 0 则跳一格。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
