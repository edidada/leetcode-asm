# 20. Valid Parentheses（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-parentheses/)

## 思路

静态字节数组当栈，右括号与栈顶配对，最后栈空才合法。

## GAS 要点

- cmpb $40, %al 这类数值立即数比较可避免字符常量写法差异。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
