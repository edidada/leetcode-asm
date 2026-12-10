# 844. Backspace String Compare（GAS 版）

[LeetCode](https://leetcode.com/problems/backspace-string-compare/)

## 思路

分别用静态缓冲区当栈处理退格，再逐字符比较结果。

## GAS 要点

- '#' 用 cmpb \ 判断，栈空时退格无效果。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
