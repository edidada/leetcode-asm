# 1021. Remove Outermost Parentheses（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-outermost-parentheses/)

## 思路

深度计数器：只有深度大于 0 时才把字符写入结果缓冲区。

## GAS 要点

- '(' 用 ASCII 40 判断，左括号先写后加深、右括号先减深度再判断。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
