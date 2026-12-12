# 3174. Clear Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/clear-digits/)

## 思路

把字符串当作栈处理：字母入栈；遇到数字时若栈非空，则弹出最近的字母。剩下的内容就是结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

