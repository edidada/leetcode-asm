# 1614. Maximum Nesting Depth of the Parentheses（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-nesting-depth-of-the-parentheses/)

## 思路

扫描字符串，遇左括号深度加一、遇右括号深度减一，同时维护最大深度。

## GAS 要点

- 最大值更新用 cmovl 一条指令完成，无需分支。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
