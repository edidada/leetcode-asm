# 150. Evaluate Reverse Polish Notation（GAS 版）

[LeetCode](https://leetcode.com/problems/evaluate-reverse-polish-notation/)

## 思路

整数栈 + 手写十进制解析：单字符 token 才可能是运算符。

## GAS 要点

- cmpb \, 1(%r10) 用第二字节判断数字；cltd + idivl 实现有符号除法。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
