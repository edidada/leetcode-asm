# 357. Count Numbers with Unique Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/count-numbers-with-unique-digits/)

## 思路

逐位累加组合数：i 位数有 9*9*8*... 个。

## GAS 要点

- n 先限制到 10，循环里 imull 逐步缩小可选数字个数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
